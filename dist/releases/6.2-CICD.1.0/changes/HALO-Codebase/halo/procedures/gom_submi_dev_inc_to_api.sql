-- liquibase formatted sql
-- changeset HALO:1764324958778 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submi_dev_inc_to_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submi_dev_inc_to_api.sql:null:c2ac9c557bbead17d5ad169c1c4df4464a034cb2:create

create or replace procedure halo.gom_submi_dev_inc_to_api (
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
------------------------------------------------ 
*/
    l_master_id     number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_mir           xmltype;
    l_mir_clob      clob;
    l_master_folder varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_requestbody   clob;
    l_xapikey       varchar2(1000) := gom_get_common_profile_value('PSR batch intake API', 'API Key');
    l_api           varchar2(1000) := gom_get_common_profile_value('PSR batch intake API', 'URL');
    l_response      clob;
begin 
    --------------------
    -- 1. Generate MIR XML from the current case
    --------------------
    begin
        l_mir := mir_export_xml.get_mir_incident(l_master_id);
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
            p_body        => l_mir_clob,
            p_http_method => 'POST'
        );

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to the batch intake API',
                p_pending_jobs => 0
            );

            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to the batch intake API',
                p_pending_jobs => 0
            );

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
            p_notes        => 'The MIR export failed for unexpected reasons',
            p_pending_jobs => 0
        );
end gom_submi_dev_inc_to_api;
/

