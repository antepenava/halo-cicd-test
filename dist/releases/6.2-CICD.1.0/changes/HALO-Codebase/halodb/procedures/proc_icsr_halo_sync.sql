-- liquibase formatted sql
-- changeset HALODB:1764246827634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\procedures\proc_icsr_halo_sync.sql
-- sqlcl_snapshot src/database/halodb/procedures/proc_icsr_halo_sync.sql:null:b9538a7ca65e78e95767d3e692e56c7e56aba7ce:create

create or replace procedure halodb.proc_icsr_halo_sync (
    p_wf_task_instance_id in number
) as

    l_sae_xapikey varchar2(200) := 'Your_API_Key_Here';
    l_sae_app_id  varchar2(200) := 'Your_App_ID_Here';
    l_sae_api     varchar2(2000) := 'https://lz4eptrpcg.execute-api.us-east-1.amazonaws.com/UAT/halo-parque-conversion';
    l_requestbody clob;
    l_response    clob;
    l_master_id   number := halo.gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision_id number := halo.gom_current_prec_revision(l_master_id);
begin
    -- Constructing the JSON body
    l_requestbody :=
        json_object(
            'master_id' value l_master_id,
            'revision_id' value l_revision_id
        );

    -- Clearing any existing headers
    apex_web_service.g_request_headers.delete();

    -- Setting request headers
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'Authorization';
    apex_web_service.g_request_headers(2).value := l_sae_xapikey;
    apex_web_service.g_request_headers(3).name := 'X-App-Id';
    apex_web_service.g_request_headers(3).value := l_sae_app_id;

    -- Making the REST request
    l_response := apex_web_service.make_rest_request(
        p_url         => l_sae_api,
        p_body        => l_requestbody,
        p_http_method => 'POST'
    );

    -- Checking the response status
    if apex_web_service.g_status_code not in ( 200, 202 ) then
--        gom_write_log('ERROR: HALO_FLOW_ERROR - Unable to call Sync:' || dbms_lob.substr(l_response, 3500));
        return;
    end if;

    -- Optionally handle a positive response
--    gom_write_log('SUCCESS: Response received successfully.');

--EXCEPTION
--    WHEN OTHERS THEN
----        gom_write_log('EXCEPTION: Error in PROC_ICSR_HALO_SYNC - ' || SQLERRM);
end proc_icsr_halo_sync;
/

