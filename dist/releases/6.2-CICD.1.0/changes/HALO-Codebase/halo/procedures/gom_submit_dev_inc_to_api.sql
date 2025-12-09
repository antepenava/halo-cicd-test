-- liquibase formatted sql
-- changeset HALO:1764324958862 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_dev_inc_to_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_dev_inc_to_api.sql:null:e8b9980949fe877e499e120b06beaf1a79a839f2:create

create or replace procedure halo.gom_submit_dev_inc_to_api (
    p_wf_task_instance_id in number
) is 
/*
------------------------------------------------ 
Purpose:           This automation calls an API (Typically a HALO Device intake API):
 
1. Generate a MIR XML from the current case
2. Build json including attachments and MIR XML
3. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body
4. Update the workflow history of the record and complete the step
5. On errors: Stop, and flag the workflow step. Details are written to the workflow history
Input/Output:      p_wf_task_instance_id: Task instance to complete 
Changes:           1.0, 2022-04-01 Created (PSP)
                   1.1, 2022-05-03 Fixed multiple bugs for APIs and API call. also updated XML creation for approval record. (Praveen Gupta)
				   1.2, 2022-08-05 Commented out PSR and SAE section as those are moved to report specific procs. (Praveen Gupta) HLP-1547
				   1.3, 2022-09-15 Updated to generate HCP XML. (Praveen Gupta) HLP-2301
                   1.4, 2022-09-15 Praveen Gupta HLP-1547 reporttype set to MIR. Added response to task notes
                   2.0 2022-11-10 PSP: Updated error handling to stop processing if not url is provided https://insife.atlassian.net/browse/HLP-2755
------------------------------------------------ 
*/
    l_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_parent_master_id number;
    l_revision         number := gom_current_prec_revision(l_master_id);
    l_mir              xmltype;
    l_mir_clob         clob;
    l_master_folder    varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_requestbody      clob;
    l_xapikey          varchar2(1000) := gom_decrypt(gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'API_KEY'));
    l_api              varchar2(1000) := gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'MIR_API_URL');
    l_app_id           varchar2(1000) := gom_get_common_profile_value('CLIENT_CASE_SUBMIT_API', 'X-App-Id');
    l_response         clob;
    l_count_master_id  number;
    l_reporttype       varchar2(3) := 'MIR';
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
    -- 1. Generate Patient HCP MIR XML from the current case. p_Flavour=1 is HCP schema
    --------------------
    begin
        l_mir := mir_export_xml.get_mir_incident(
            p_master_id => l_master_id,
            p_flavour   => 1
        );
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to generate MIR file',
                p_pending_jobs => 0
            );

            return;
    end;
    
    -- Convert the xmlfile to a clob
    begin
        select
            l_mir.getclobval
        into l_mir_clob
        from
            dual;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to convert the MIR file',
                p_pending_jobs => 0
            );

            return;
    end;
   
    --------------------
    -- 2. Build json including attachments and MIR XML
    --------------------
    begin
        select
            json_object(
                'reportType' value l_reporttype,
                'report' value l_mir_clob
            returning clob)
        into l_requestbody
        from
            dual;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to prepare the MIR file for export' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;
   
    --------------------
    -- 3. Rest call to Device intake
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
                p_notes        => 'Failed to forward the MIR to source API.'
                           || sqlerrm
                           || l_response,
                p_pending_jobs => 0
            );

            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to source API.' || sqlerrm,
                p_pending_jobs => 0
            );  
            /*
			IF l_reportType = 'PSR' THEN
				UPDATE PSR_BATCH SET API_RESPONSE  = l_response where master_id = l_master_id;
			ELSE
				UPDATE SAE_BATCH SET API_RESPONSE  = l_response where master_id = l_master_id;
			END IF;
			*/
            return;
    end;
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'MIR file successfully generated and passed on to the source API.',
        p_pending_jobs => 0
    );  
    
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The MIR export failed for unexpected reasons',
            p_pending_jobs => 0
        );
end gom_submit_dev_inc_to_api;
/

