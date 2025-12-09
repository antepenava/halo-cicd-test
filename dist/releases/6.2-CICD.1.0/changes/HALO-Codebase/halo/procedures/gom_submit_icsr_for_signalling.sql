-- liquibase formatted sql
-- changeset HALO:1764324959104 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_icsr_for_signalling.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_icsr_for_signalling.sql:null:da4d2b6ff1521fb2b86ab60c836cb3e4439701ae:create

create or replace procedure halo.gom_submit_icsr_for_signalling (
    p_wf_task_instance_id in number
) is 
/*
------------------------------------------------ 
Purpose:           This automation calls an external configured  API to share ICSR JSON with Signal Detection system
 
1. Generate an ICSR JSON from the current case
2. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body
4. Update the workflow history of the record and complete the step
5. On errors: Stop, and flag the workflow step. Details are written to the workflow history
Input/Output:      p_wf_task_instance_id: Task instance to complete 
Changes:           1.0, 2022-05-08 Initial version. (Praveen Gupta)
                   2.0 2022-11-10 PSP: Updated error handling to stop processing if not url is provided https://insife.atlassian.net/browse/HLP-2755
                                       Added return statement to the exception block after REST call. 
------------------------------------------------ 
*/
    l_master_id     number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision      number := gom_current_prec_revision(l_master_id);
    l_icsrjson      clob;
    l_master_folder varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_xapikey       varchar2(1000) := gom_decrypt(gom_get_common_profile_value('ICSR Export to Signaling', 'API_KEY'));
    l_api           varchar2(1000) := gom_get_common_profile_value('ICSR Export to Signaling', 'URL');
    l_response      clob;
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

    begin
        l_icsrjson := icsr_export_json.get_halo_icsr_msg(
            p_master_id => l_master_id,
            p_revision  => l_revision,
            p_flavor    => 1
        );

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to generate ICSR JSON' || dbms_utility.format_error_backtrace(),
                p_pending_jobs => 0
            );

            return;
    end;

    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(2).name := 'Content-Type';
    apex_web_service.g_request_headers(2).value := 'application/json';
    apex_web_service.g_request_headers(1).name := 'API_KEY';
    apex_web_service.g_request_headers(1).value := l_xapikey;
    apex_web_service.g_request_headers(3).name := 'accept';
    apex_web_service.g_request_headers(3).value := '*/*';
    begin
        l_response := apex_web_service.make_rest_request(
            p_url         => l_api,
            p_body        => l_icsrjson,
            p_http_method => 'POST'
        );

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the ICSR JSON to the signal detection ' || l_response,
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_SUBMIT_ICSR_FOR_SIGNALLING', 4,
                                     'ERROR: GOM_SUBMIT_ICSR_FOR_SIGNALLING - 1 ' || sqlerrm);

            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the ICSR JSON to the signal detection',
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_SUBMIT_ICSR_FOR_SIGNALLING', 4,
                                     'ERROR: GOM_SUBMIT_ICSR_FOR_SIGNALLING - 2 ' || sqlerrm);

            return;
    end;
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'ICSR JSON file successfully generated and passed on to the signal detection',
        p_pending_jobs => 0
    );  
    
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date); 
    
    --INSERT INTO tab5 VALUES(l_master_id,l_response,sysdate); 
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The ICSR JSON export failed for unexpected reasons',
            p_pending_jobs => 0
        );
end gom_submit_icsr_for_signalling;
/

