-- liquibase formatted sql
-- changeset HALO:1764324959443 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_psr_to_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_psr_to_api.sql:null:2c0aff5436316335870d032edd3abd9bda0a91b6:create

create or replace procedure halo.gom_submit_psr_to_api (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation calls an API to submit configured client of PSR case updates in HALO: 
 
1. Build json including attachments 
2. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body 
3. Update the workflow history of the record and complete the step 
4. On errors: Stop, and flag the workflow step. Details are written to the workflow history 
 
Input/Output:      p_wf_task_instance_id: Task instance to complete  
Changes:           1.0, 2022-04-26 Created (Praveen Gupta)  
				   1.1, 2022-06-15 Updated for API parameters update
                   1.2, 2022-07-29 Updated 1. Attachment JSON structure
                                           2. PSR Response JSON  
                                           3. Added MIR_REPORTER_DETAILS_TYPE_ID logic 
                                           4. API Headers updated and value of PSR_API_URL,X-App-Id updated
                   1.3, 2022-10-12 Upated PSR_APPROVAL join with table MIR_REPORTER_DETAILS (Mitanshu Gupta)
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
    l_api            varchar2(1000) := gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'PSR_API_URL');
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
                'reportDate' value to_char(psr.report_date, 'YYYYMMDD'),
                        'psrType' value '1',
                        'psrId' value psr.psr_identifier,
                        'reporterContactPersonFirstName' value mrd.contact_first_name,
                        'reporterContactPersonSecondName' value mrd.contact_last_name,
                        'reporterOrgEmailAddress' value mrd.email_address,
                        'nomenclatureCode' value psr.gmdn_code,
                        'modelNum' value psr.model_num,
                        'mfrName' value mrd.org_name,
                        'status' value decode(psr.approval_status, 2, 'Approved', 3, 'Rejected',
                                              4, 'Closed', null),
                        'approvalDateFrom' value to_char(psr.approval_start_date, 'YYYYMMDD'),
                        'approvalDateTo' value to_char(psr.approval_end_date, 'YYYYMMDD'),
                        'comments' value ' '
            )
        into l_reportjson
        from
            psr_approval              psr,
            mir_reporter_details      mrd,
            mir_contact_info_reporter mci
        where
                psr.mir_reporter_details_id = mrd.mir_reporter_details_id (+)
            and psr.master_id = mci.master_id (+)
            and psr.revision = mci.revision (+)
            and psr.master_id = l_master_id
            and psr.revision = l_revision; 
         
          --INSERT INTO halo.tetsing_PSR VALUES(l_master_id,'Testing2'); 
 
        -- Build full json body 
        select
            json_object(
                'reportType' value 'PSR',
                'report' value l_reportjson
            format json,
                'attachments' value l_attachmentjson
            format json returning clob)
        into l_requestbody
        from
            dual; 
         
        --INSERT INTO halo.tab5(id,jsont,timet) values (l_master_id,l_requestBody,systimestamp); 
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to prepare the PSR for export' || sqlerrm,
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

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the PSR to the intake API. Error code '
                           || apex_web_service.g_status_code
                           || '. '
                           || l_response,
                p_pending_jobs => 0
            );

            gom_write_log('ERROR: GOM_SUBMIT_PSR_TO_API - Error: '
                          || l_response
                          || '. Payload: ' || l_requestbody);
            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the PSR to the intake API. Response from service: ' || l_response,
                p_pending_jobs => 0
            );

            return;
    end; 
 
    -- Update the workflow history 
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'PSR file successfully generated and passed on to the Device import',
        p_pending_jobs => 0
    );   
 
    -- Complete workflow step 
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The PSR export failed for unexpected reasons',
            p_pending_jobs => 0
        );
end gom_submit_psr_to_api;
/

