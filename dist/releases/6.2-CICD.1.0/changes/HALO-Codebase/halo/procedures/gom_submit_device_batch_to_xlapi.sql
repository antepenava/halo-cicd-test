-- liquibase formatted sql
-- changeset HALO:1764246525138 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_device_batch_to_xlapi.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_device_batch_to_xlapi.sql:null:cdb5d02642929966f449bf152d39f1125379ea23:create

create or replace procedure halo.gom_submit_device_batch_to_xlapi (
    p_wf_task_instance_id in number
) is 
/*
------------------------------------------------ 
Purpose:           This automation calls an API (Typically a HALO Device intake API):
1. Generate a MIR XML from the current case
2. Build PSR or SAE json including attachments and MIR XML
3. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body
4. Update the workflow history of the record and complete the step
5. On errors: Stop, and flag the workflow step. Details are written to the workflow history
Input/Output:      p_wf_task_instance_id: Task instance to complete 
Changes:           1.0, 2022-04-01 Created (PSP)
                   1.1, 2022-05-03 Fixed multiple bugs for APIs and API call. also updated XML creation for approval record. (Praveen Gupta)
                   1.2, 2022-05-12 Added upper conditions for document processing(Anupam Gupta)
                   1.3, 2022-05-17 Updated condition for selection of PSR or SAE report type(Anupam Gupta)
                   1.4, 2022-10-12 Updated PSR JSON Wrapper and table join b/w PSR_APPROVAL and MIR_REPORTER_DETAILS(Mitanshu Gupta)
                 1.4.1, 2022-10-17 Added SAE JSON wrapper (Mitanshu Gupta) JIRA-2506 
                 2.0 2022-11-10 PSP: Updated error handling to stop processing if not url is provided https://insife.atlassian.net/browse/HLP-2755
				 2.1, 2022-11-14 Added 'numDevicesUsedTotal' value SAB.DEVICES_USED_TO_DATE tag. Removed invest rows (Mitanshu Gupta) JIRA-2506 

------------------------------------------------ 
*/
    l_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_parent_master_id number;
    l_revision         number := gom_current_prec_revision(l_master_id);
    l_mir              xmltype;
    l_mir_clob         clob;
    l_status           varchar2(4000);
    l_attachmentjson   clob;
    l_reportjson       clob;
    l_attachment_id    number;
    l_master_folder    varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_requestbody      clob;
    l_xapikey          varchar2(1000) := gom_get_common_profile_value('Device batch XL intake API', 'API Key');
    l_api              varchar2(1000) := gom_get_common_profile_value('Device batch XL intake API', 'URL');
    l_response         clob;
    l_count_master_id  number;
    l_reporttype       varchar2(3);
begin 

    -- Make sure that an API url is provided - if not, the rest call fails maliciously bypassing normal exception handling!
    if l_api is null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'API endpoint is not configured',
            p_pending_jobs => 0
        );

        return;
    end if;

    --------------------
    -- 1. Generate MIR XML from the current case
    --------------------
    begin
        select
            count(*)
        into l_count_master_id
        from
            psr_batch    pba,
            psr_approval pap
        where
                pba.psr_identifier = pap.psr_identifier
            and pba.master_id = l_master_id;

        if l_count_master_id > 0 then
            l_reporttype := 'PSR';
            select
                master_id
            into l_parent_master_id
            from
                psr_approval
            where
                psr_identifier = (
                    select
                        psr_identifier
                    from
                        psr_batch
                    where
                        master_id = l_master_id
                );

            begin
                select
                    json_object(
                        'reportDate' value to_char(psr.report_date, 'YYYYMMDD'),
                                'reporterContactPersonFirstName' value mrd.contact_first_name,
                                'reporterContactPersonSecondName' value mrd.contact_last_name,
                                'reporterOrgEmailAddress' value mrd.email_address,
                                'mfrName' value mrd.org_name
                    )
                into l_reportjson
                from
                    psr_approval         psr,
                    mir_reporter_details mrd
                where
                        psr.mir_reporter_details_id = mrd.mir_reporter_details_id (+)
                    and psr.master_id = l_parent_master_id
                    and psr.revision = l_revision;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Unable to generate PSR JSON Wrapper',
                        p_pending_jobs => 0
                    );

                    l_status := 'Unable to generate PSR JSON Wrapper'
                                || l_status
                                || '. '
                                || sqlerrm
                                || chr(13)
                                || chr(10)
                                || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                             l_status);
                    return;
            end;

        else
            l_reporttype := 'SAE';
            begin
                select
                    json_object(
                        'reporterOrgName' value sab.org_name,
                                'reporterContactPersonFirstName' value sab.contact_first_name,
                                'reporterContactPersonSecondName' value sab.contact_last_name,
                                'reporterOrgEmailAddress' value sab.contact_email,
                                'eudamedId' value sab.eudamed_id,
                                'clinicalInvestigationType' value to_char(sab.gbni_clinical_investigation),
                                'clinicalTitle' value sab.ci_title,
                                'cipNumber' value sab.cip_number,
                                'reportType' value to_char(sab.report_type),
                                'reportingPeriod' value sab.reporting_period_quarter,
                                'reportingPeriodAnnual' value sab.reporting_period_annual,
                                'irasId' value nvl(
                            to_char(sab.iras_project_id),
                            '-'
                        ),
                                'mhraClinicalNo' value sab.mhra_ci_id,
                                'msNcaRef' value sab.reference_numbers,
                                'refMemberState' value sab.reference_member_states,
                                'numPatientsEnrolledTotal' value sab.patient_enrolled_to_date,
                                'numPatientsEnrolledPerCountry' value sab.patient_enrolled_to_date_per_country,
                                'numDevicesUsedTotal' value sab.devices_used_to_date,
                                'numDevicesUsedPerCountry' value sab.devices_used_to_date_per_country,
                                'dateOfReport' value to_char(sab.report_date, 'YYYYMMDD'),
                                'deviceType' value sab.device_type,
                                'deviceModel' value sab.model_num
                    )
                into l_reportjson
                from
                    sae_batch sab
                where
                        sab.master_id = l_master_id
                    and sab.revision = l_revision;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Unable to generate SAE JSON Wrapper',
                        p_pending_jobs => 0
                    );

                    l_status := 'Unable to generate SAE JSON Wrapper'
                                || l_status
                                || '. '
                                || sqlerrm
                                || chr(13)
                                || chr(10)
                                || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                             l_status);
                    return;
            end;

        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to generate JSON',
                p_pending_jobs => 0
            );

            l_status := 'Unable to generate JSON Wrapper'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                     l_status);
            return;
    end;
    --------------------
    -- 2. Build json including attachments and MIR XML
    --------------------
    begin
            -- Build attachment json part..
        select
            json_arrayagg(
                json_object(
                    'id' value id,
                            'parent_master_id' value l_master_id,
                            'url' value gom_s3_presigned_url(key, 1)
                returning clob)
            returning clob)
        into l_attachmentjson
        from
            (
                select
                    xt."Key" key,
                    a.id
                from
                    gom_process_master m,
                    (
                        select
                            *
                        from
                            gom_attachment
                        where
                            upper(author) in ( 'INCIDENTS', 'PRIMARY' )
                    )                  a,
                    xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                    'ListBucketResult/Contents'
                            passing ( sys.xmltype.createxml(gom_s3_listobjects(l_master_folder)) )
                        columns
                            "Key" varchar2(4000) path 'Key'
                    )                  xt
                where
                    ( m.master_id = l_master_id )
                    and m.master_id = a.master_id
                    and m.revision = a.revision
                    and xt."Key" = a.object_store_ref_key
                    and nvl(m.master_deactivated, 0) = 0
                    and m.current_revision = 1
            );

        select
            json_object(
                'reportType' value l_reporttype,
                'report' value l_reportjson
            format json,
                'attachmentURLs' value l_attachmentjson
            format json returning clob)
        into l_requestbody
        from
            dual;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to prepare the JSON file for export' || sqlerrm,
                p_pending_jobs => 0
            );

            l_status := 'Unable to attachment JSON'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                     l_status);
            return;
    end;
    --------------------
    -- 3. Rest call to Device intake
    --------------------
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'x-api-key';
    apex_web_service.g_request_headers(2).value := l_xapikey;
    begin
        l_response := apex_web_service.make_rest_request(
            p_url         => l_api,
            p_body        => l_requestbody,
            p_http_method => 'POST'
        );

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to the batch intake API',
                p_pending_jobs => 0
            );

            l_status := 'Failed to forward the MIR to the batch intake API'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                     l_status);
            return;
        end if;

        if l_reporttype = 'PSR' then
            update psr_batch
            set
                api_response = l_response
            where
                master_id = l_master_id;

        else
            update sae_batch
            set
                api_response = l_response
            where
                master_id = l_master_id;

        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to the batch intake API',
                p_pending_jobs => 0
            );

            if l_reporttype = 'PSR' then
                update psr_batch
                set
                    api_response = l_response
                where
                    master_id = l_master_id;

            else
                update sae_batch
                set
                    api_response = l_response
                where
                    master_id = l_master_id;

            end if;

            l_status := 'Failed to forward the MIR to the batch intake API'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                     l_status);
            return;
    end;
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'MIR file successfully generated and passed on to the Device import',
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The JSON export failed for unexpected reasons',
            p_pending_jobs => 0
        );

        l_status := 'The JSON export failed for unexpected reasons'
                    || l_status
                    || '. '
                    || sqlerrm
                    || chr(13)
                    || chr(10)
                    || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_SUBMIT_DEVICE_BATCH_TO_XLAPI', 4,
                                 l_status);
end gom_submit_device_batch_to_xlapi;
/

