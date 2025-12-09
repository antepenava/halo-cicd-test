-- liquibase formatted sql
-- changeset HALO:1764246476741 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_sae_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_sae_data_insert_call.sql:null:39134eb682e5084a1853dcc5607470b44ce06780:create

create or replace procedure halo.gom_device_sae_data_insert_call (
    p_input_json     clob,
    p_master_id      out number,
    p_attachmenturls out clob,
    p_status         out varchar2
) as 
/******************************************************************************************************   
  File Name            : GOM_DEVICE_SAE_DATA_INSERT_CALL.sql   
  Purpose              : Creates an SAE record based on the source
  Input                : JSON payload as CLOB
  Modified by          : Version 1.5 28-02-2023 Mitanshu JIRA-3447 Added wrapper fields in other device forms 
                         Version 1.4 31-10-2022 Mitanshu JIRA - 1949 Added missing sae fields
                         Version 1.3 04-08-2022 Mitanshu Removed Hardcoded Wf_name and update JSON import structures 
                         Version 1.2 17-05-2022 Mitanshu "Added condition for migration code and added XML import code"
                         Version 1.1 12-05-2022 Anupam Gupta "Attachment type is considered for differential document processing"
                         Version 1, 26-04-2022, Praveen Gupta 
******************************************************************************************************/  
--l_target_wf_task_id NUMBER := GOM_GET_COMMON_PROFILE_VALUE('Device intake SAE', 'Workflow Task ID'); --Check for SAE workflow.
    l_sae_count               integer;
    v_parent_master_id        integer := null;
    l_process_id              number;
    v_new_master_id           number;
    l_attachmenturls          clob;
    v_instance_id_out         number;
    l_status                  varchar2(4000);
    l_id                      number;
    l_s3folder                varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_record_prefix           varchar2(255) := gom_get_common_profile_value('Device intake module', 'Record prefix');
    l_wf_name                 varchar2(100) := gom_get_common_profile_value('DEVICE WORKFLOW', 'SAE_BATCH');
    v_mfr_reporter_details_pk number;
    v_schedule_task           integer;
    v_sae_status              integer;
    v_sae_record_type         integer := 1;
    v_master_wf_complete      integer;
    l_xml_doc_url             varchar2(4000);
    l_device_pk               number;
    l_xml_doc                 clob;
    l_filename                varchar2(250);
    l_migration_flag          integer := 0;
    l_wf_id                   integer;
    l_mir_device_info_id      number;
begin
    begin
        select
            wf_id,
            wf_coreprocess
        into
            l_wf_id,
            l_process_id
        from
            gom_wf
        where
            wf_name = l_wf_name;

    exception
        when others then
            l_status := 'Failed to Access WF_ID'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;

    for sae_rec in (
        select
            *
        from
            json_table ( p_input_json, '$.report'
                columns (
                    migrationflag integer path '$.migrationFlag',
                    reporterorgname varchar2 ( 255 ) path '$.reporterOrgName',
                    reportercontactpersonfirstname varchar2 ( 255 ) path '$.reporterContactPersonFirstName',
                    reportercontactpersonsecondname varchar2 ( 255 ) path '$.reporterContactPersonSecondName',
                    reporterorgemailaddress varchar2 ( 255 ) path '$.reporterOrgEmailAddress',
                    eudamedid varchar2 ( 50 ) path '$.eudamedId',
                    clinicalinvestigationtype number path '$.clinicalInvestigationType',
                    clinicaltitle varchar2 ( 4000 ) path '$.clinicalTitle',
                    cipnumber varchar2 ( 50 ) path '$.cipNumber',
                    reporttype number path '$.reportType',
                    reportingperiod varchar2 ( 2 ) path '$.reportingPeriod',
                    reportingperiodannual varchar2 ( 50 ) path '$.reportingPeriodAnnual',
                    irasid varchar2 ( 255 ) path '$.irasId',
                    mhraclinicalno varchar2 ( 50 ) path '$.mhraClinicalNo',
                    msncaref varchar2 ( 4000 ) path '$.msNcaRef',
                    refmemberstate varchar2 ( 255 ) path '$.refMemberState',
                    numpatientsenrolledtotal number path '$.numPatientsEnrolledTotal',
                    numpatientsenrolledpercountry varchar2 ( 4000 ) path '$.numPatientsEnrolledPerCountry',
                    numinvestdevicestotal number path '$.numInvestDevicesTotal',
                    numinvestdevicespercountry varchar2 ( 4000 ) path '$.numInvestDevicesPerCountry',
                    numdevicesusedtotal number path '$.numDevicesUsedTotal',
                    numdevicesusedpercountry varchar2 ( 4000 ) path '$.numDevicesUsedPerCountry',
                    dateofreport varchar2 ( 20 ) path '$.dateOfReport',
                    devicetype varchar2 ( 255 ) path '$.deviceType',
                    devicemodel varchar2 ( 300 ) path '$.deviceModel'
                )
            )
    ) loop
        begin --Check if SAE ID exists
            l_migration_flag := sae_rec.migrationflag;
            select
                count(*)
            into l_sae_count
            from
                sae_batch
            where
                cip_number = sae_rec.cipnumber;

            if l_sae_count > 0 then
                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         'SAE ID: '
                                         || sae_rec.cipnumber
                                         || ' already exists.');

                select
                    min(master_id)
                into v_parent_master_id
                from
                    sae_batch
                where
                    cip_number = sae_rec.cipnumber;

            end if;

        end;
        --Migration records shall have SAEType=4. These will be marked complete.
        begin --START gom_process_master new record
            gom_create_new_record(
                p_parent_id      => v_parent_master_id,
                p_wf_coreprocess => l_process_id,
                p_org_dest_id    => null, --l_destination_master_id,   
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => l_record_prefix || sae_rec.cipnumber,
                p_master_url     => sae_rec.cipnumber,
                p_wf_id          => l_wf_id,
                p_description    => null,
                p_type           => null, --v_sae_record_type, --Need to replace with actual SAE record type
                p_comments       => null,
                p_new_record     => v_new_master_id,
                p_schedule       => 1,
                p_wf_task_id     => null
            );

            p_master_id := v_new_master_id;
        exception
            when others then
                l_status := 'Master ID: '
                            || v_new_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --FINISH gom_process_master new record
            /*--Migration SAE records shall be closed.
            IF l_migration_flag = 1 THEN
                UPDATE GOM_PROCESS_MASTER SET MASTER_WORKFLOW_COMPLETE=1 WHERE MASTER_ID=v_new_master_id;
            END IF;
            */
        begin --START REPORTER DETAILS
            insert into mir_reporter_details (
                mir_reporter_details_id,
                org_name,
                contact_first_name,
                contact_last_name,
                email_address,
                mir_reporter_details_type_id,
                created_date
            ) values ( seq_mir_reporter_details_pk.nextval,
                       sae_rec.reporterorgname,
                       sae_rec.reportercontactpersonfirstname,
                       sae_rec.reportercontactpersonsecondname,
                       sae_rec.reporterorgemailaddress,
                       1, --Manufacturer
                       systimestamp ) returning mir_reporter_details_id into v_mfr_reporter_details_pk;

        exception
            when others then
                l_status := 'SAE Integration: Failed to insert data in MIR_REPORTER_DETAILS table for SAE ID: '
                            || sae_rec.cipnumber
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END REPORTER DETAILS
        begin
            insert into mir_contact_info_reporter (
                master_id,
                revision,
                mir_contact_info_reporter_id,
                mir_contact_info_auth_rep_details_id,
                mir_contact_info_mfr_rep_details_id,
                mir_contact_info_other_rep_details_id,
                status_reporter,
                mir_reporter_details_type_id,
                other_reporter_type_text
            ) values ( v_new_master_id,
                       1,
                       seq_mir_contact_info_reporter_pk.nextval,
                       null,
                       v_mfr_reporter_details_pk,
                       null,
                       'Manufacturer',
                       1,
                       null );

        exception
            when others then
                l_status := 'SAE Integration: Failed to insert data in MIR_CONTACT_INFO_REPORTER table for SAE ID: '
                            || sae_rec.cipnumber
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END MIR CONTACT INFO REPORTER TABLE
        begin
            select
                seq_mir_device_info_pk.nextval
            into l_mir_device_info_id
            from
                dual;

            insert into mir_device_info (
                mir_device_info_id,
                master_id,
                revision,
                model_num,
                ivd_device_desc,
                covid_related_flag
            ) values ( l_mir_device_info_id,
                       v_new_master_id,
                       1,
                       sae_rec.devicemodel,
                       sae_rec.devicetype,
                       0 );

        exception
            when others then
                l_status := 'SAE Integration: Failed to insert data in MIR_DEVICE_INFO table for SAE ID: '
                            || sae_rec.cipnumber
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end;

        begin --START BATCH ENTRY
            insert into sae_batch (
                master_id,
                revision,
                gbni_clinical_investigation,
                eudamed_id,
                ci_title,
                cip_number,
                report_type,
                reporting_period_quarter,
                reporting_period_annual,
                iras_project_id,
                mhra_ci_id,
                org_name,
                contact_first_name,
                contact_last_name,
                contact_email,
                reference_numbers,
                reference_member_states,
                patient_enrolled_to_date,
                devices_used_to_date,
                devices_used_to_date_per_country,
                patient_enrolled_to_date_per_country,
                report_date,
                device_type,
                model_num
            ) values ( v_new_master_id,
                       1,
                       sae_rec.clinicalinvestigationtype,
                       sae_rec.eudamedid,
                       sae_rec.clinicaltitle,
                       sae_rec.cipnumber,
                       sae_rec.reporttype,
                       sae_rec.reportingperiod,
                       sae_rec.reportingperiodannual,
                       sae_rec.irasid,
                       sae_rec.mhraclinicalno,
                       sae_rec.reporterorgname,
                       sae_rec.reportercontactpersonfirstname,
                       sae_rec.reportercontactpersonsecondname,
                       sae_rec.reporterorgemailaddress,
                       sae_rec.msncaref,
                       sae_rec.refmemberstate,
                       sae_rec.numpatientsenrolledtotal,
                       sae_rec.numdevicesusedtotal,
                       sae_rec.numdevicesusedpercountry,
                       sae_rec.numpatientsenrolledpercountry,
                       to_date(sae_rec.dateofreport, 'yyyymmdd'),
                       sae_rec.devicetype,
                       sae_rec.devicemodel );

            commit;
        exception
            when others then
                l_status := 'Failed to insert data in SAE_BATCH table for SAE ID: '
                            || sae_rec.cipnumber
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END BATCH ENTRY
        begin
            insert into mir_incident (
                mir_incident_id,
                master_id,
                revision,
                mir_device_info_id,
                created_date
            ) values ( seq_mir_incident_pk.nextval,
                       v_new_master_id,
                       1,
                       l_mir_device_info_id,
                       current_timestamp );

            commit;
        exception
            when others then
                l_status := 'SAE Integration: Failed to insert data in MIR INCIDENT table for SAE ID: '
                            || sae_rec.cipnumber
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end;

        if l_migration_flag = 1 then
            begin
                begin
                    select
                        url
                    into l_xml_doc_url
                    from
                        json_table ( p_input_json, '$' null on error
                            columns (
                                url varchar2 path '$.URL'
                            )
                        );

                exception
                    when others then
                        halo_db_logger.write_log('REST',
                                                 'HALO',
                                                 null,
                                                 'GOM_DEVICE_SAE_DATA_INSERT_CALL',
                                                 4,
                                                 'Unable to retrieve the URL attribute of the API input file.  Unhandled exception: '
                                                 || sqlerrm
                                                 || chr(13)
                                                 || chr(10)
                                                 || dbms_utility.format_error_backtrace());

                        return;
                end;

                if l_xml_doc_url is null then
                    l_status := 'No XML file found / no URL present - please provide a valid URL for the Device report file. I.e. {"URL":"https:/my-presigned-XML-url"}'
                    ;
                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                             'No XML file found / no URL present - please provide a valid URL for the Device report file'
                                             );
                    p_status := l_status;
                    return;
                end if; 
				-- Load XML document from URL 
                l_xml_doc := gom_download_url_object_clob(p_object_url => l_xml_doc_url);
                begin
                    l_device_pk := mir_import_xml.import_mir(
                        p_xml       => l_xml_doc,
                        p_master_id => v_new_master_id,
                        p_revision  => 1
                    );
                exception
                    when others then
                        l_status := 'SAE Integration: Unable to import manufacturer and reporter details for PSR ID: '
                                    || sae_rec.cipnumber
                                    || '. '
                                    || sqlerrm
                                    || chr(13)
                                    || chr(10)
                                    || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                                 l_status);
                        p_status := l_status;
                        return;
                end;

            end;
        end if;

    end loop;

    begin --Start gom_attachment entry
        for attach_rec in (
            select
                *
            from
                json_table ( to_clob(p_input_json), '$.attachments[*]'
                    columns (
                        id varchar2 path '$.id',
                        name varchar2 path '$.name',
                        title varchar2 path '$.title',
                        type varchar2 path '$.type',
                        comments varchar2 path '$.comments'
                    )
                )
        ) loop
            if l_migration_flag = 1 then
                l_filename := attach_rec.id
                              || '_'
                              || attach_rec.name;
            else
                l_filename := attach_rec.name;
            end if;

            gom_add_attachment(
                p_master_id            => v_new_master_id,
                p_revision             => 1,
                p_object_store_ref_key => l_s3folder
                                          || '/'
                                          || get_unique_key(v_new_master_id)
                                          || '/'
                                          || l_filename,
                p_filename             => l_filename,
                p_title                => attach_rec.name,
                p_description          => attach_rec.id,
                p_author               => attach_rec.type,
                p_comments             => attach_rec.comments,
                p_related_narrative    => '',
                p_blob                 => null,
                p_id                   => l_id
            );

        end loop;
    exception
        when others then
            l_status := 'GOM_DEVICE_SAE_DATA_INSERT_CALL : Failed to attach documents for document ID: '
                        || l_id
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            return;
    end; --End GOM_ATTACHMENT entry  
    begin
        if l_migration_flag = 1 then
            p_attachmenturls := null;
        else
            select
                json_object(
                    'attachmentURLs' value json_arrayagg(
                        json_object(
                            'id' value description,
                                    'url' value gom_s3_presigned_url(
                                p_object       => object_store_ref_key,
                                p_strip_quotes => 1,
                                p_type         => 'POST'
                            )
                        returning clob)
                    returning clob)
                returning clob)
            into l_attachmenturls
            from
                gom_attachment
            where
                    master_id = v_new_master_id
                and revision = 1;

            p_attachmenturls := l_attachmenturls;
        end if;
    exception
        when others then
            l_status := 'GOM_DEVICE_SAE_DATA_INSERT_CALL: Failed to generate attachmentURLs'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_SAE_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;

exception
    when others then
        halo_db_logger.write_log('REST',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_SAE_DATA_INSERT_CALL',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := l_status;
        return;
end gom_device_sae_data_insert_call;
/

