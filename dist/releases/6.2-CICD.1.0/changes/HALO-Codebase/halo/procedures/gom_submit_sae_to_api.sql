-- liquibase formatted sql
-- changeset HALO:1764324960006 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_sae_to_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_sae_to_api.sql:null:0400d0eed96e3dcffd09cb6fdad91757d039059a:create

create or replace procedure halo.gom_submit_sae_to_api (
    p_wf_task_instance_id in number
) is 
/*
------------------------------------------------ 
Purpose:           This automation calls an API to submit configured client of SAE case updates in HALO:
1. Build json including attachments
2. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body
3. Update the workflow history of the record and complete the step
4. On errors: Stop, and flag the workflow step. Details are written to the workflow history
Input/Output:      p_wf_task_instance_id: Task instance to complete 
Changes:           1.0, 2022-04-26 Created (Praveen Gupta)
                   1.1, 2022-08-04 Updated JSON formation(Mitanshu)
                   2.0 2022-11-10 PSP: Updated error handling to stop processing if not url is provided https://insife.atlassian.net/browse/HLP-2755
------------------------------------------------ 
*/
    l_master_id      number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision       number := gom_current_prec_revision(l_master_id);
    l_attachmentjson clob;
    l_reportjson     clob;
    l_attachment_id  number;
    l_master_folder  varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_requestbody    clob;
    l_xapikey        varchar2(1000) := gom_decrypt(gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'API_KEY'));
    l_api            varchar2(1000) := gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'SAE_API_URL');
    l_app_id         varchar2(1000) := gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'X-App-Id');
    l_response       clob;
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
    -- 1. Build json including attachments and inner report json
    --------------------
    begin
            -- Build attachment json part..
        select
            json_arrayagg(
                json_object(
                    'id' value a.description,
                            'type' value a.author,
                            'name' value nvl(filename, ' '),
                            'title' value nvl(title, ' '),
                            'comments' value nvl(comments, ' ')
                absent on null)
            returning clob)
        into l_attachmentjson
        from
            gom_process_master m,
            gom_attachment     a
        where
                m.master_id = a.master_id (+)
            and m.revision = a.revision (+)
            and m.master_id = l_master_id
            and m.revision = l_revision;
        --Build JSON report part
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
                        'numInvestDevicesTotal' value sab.devices_used_to_date,
                        'numInvestDevicesPerCountry' value sab.devices_used_to_date_per_country,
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
        
          --INSERT INTO halo.SAE VALUES(l_master_id,'Testing2');
        -- Build full json body
        select
            json_object(
                'reportType' value 'SAE',
                'report' value l_reportjson
            format json,
                'attachments' value l_attachmentjson
            format json returning clob)
        into l_requestbody
        from
            dual;
        
        --INSERT INTO halo.SAE VALUES(l_master_id,'Testing3');
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to prepare the SAE for export' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;
    --------------------
    -- 2. Rest call to Device intake
    --------------------
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'Authorization';
    apex_web_service.g_request_headers(2).value := l_xapikey;
    apex_web_service.g_request_headers(3).name := 'X-App-Id';
    apex_web_service.g_request_headers(3).value := l_app_id;
    begin
        l_response := apex_web_service.make_rest_request(
            p_url         => l_api,
            p_body        => l_requestbody,
            p_http_method => 'POST'
        );
        --insert into testing(jsont,ID) values(l_requestBody||' RESPONSE: ' ||l_response, l_master_id);
        if apex_web_service.g_status_code not in ( 200, 202 ) then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the SAE to the intake API. Error code '
                           || apex_web_service.g_status_code
                           || '. '
                           || l_response,
                p_pending_jobs => 0
            );

            gom_write_log('ERROR: GOM_SUBMIT_SAE_TO_API - Error: '
                          || l_response
                          || '. Payload: ' || l_requestbody);
            return;
        end if;

    exception
        when others then
            --INSERT INTO halo.tetsing_SAE VALUES(l_master_id,l_requestBody);
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the SAE to the intake API. Response from service: ' || l_response,
                p_pending_jobs => 0
            );

            return;
    end;
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'SAE file successfully generated and passed on to the Device import',
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The SAE export failed for unexpected reasons',
            p_pending_jobs => 0
        );
end gom_submit_sae_to_api;
/

