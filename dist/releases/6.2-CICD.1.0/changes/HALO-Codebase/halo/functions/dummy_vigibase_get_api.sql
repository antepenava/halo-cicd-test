-- liquibase formatted sql
-- changeset HALO:1764243444912 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\dummy_vigibase_get_api.sql
-- sqlcl_snapshot src/database/halo/functions/dummy_vigibase_get_api.sql:null:1c5fa18a02d890d061a9aecd2a07e946db1f352e:create

create or replace function halo.dummy_vigibase_get_api return clob is

    l_get_ext_url   varchar2(4000) := 'https://jykhgkauhh.execute-api.eu-west-1.amazonaws.com/signal/dataqueryrun?query_execution_id='
    ;
    l_json_response clob;
    l_jobid         varchar2(4000) := '9e0a9bbd-5f51-4525-a8d1-b25a2fbd6580';
begin
    -- Make the web service request using GET method
    apex_web_service.g_request_headers.delete;
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    l_json_response := apex_web_service.make_rest_request(
        p_url         => l_get_ext_url || l_jobid,
        p_http_method => 'GET'
    );

    return l_json_response;
exception
    when others then
        return 'Error: ' || sqlerrm;
end;
/

