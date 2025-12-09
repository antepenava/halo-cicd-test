-- liquibase formatted sql
-- changeset HALO:1764324106982 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\eb05_api_call.sql
-- sqlcl_snapshot src/database/halo/functions/eb05_api_call.sql:null:1e3b3020940ead1bfe405052505ab1881a55abd9:create

create or replace function halo.eb05_api_call (
    p_method       in varchar2 default 'GET',
    p_job_id       varchar2 default '',
    p_request_body clob default ''
) return clob is
------------------------------------------------
-- Purpose:            Calls the external EB05 calculation API with the specified method, job ID, and request body.
-- Input Parameters:   p_method: HTTP method to be used for the API call (default is 'GET').
--                     p_job_id: Job ID for the API call (used in the URL for 'GET' method).
--                     p_request_body: Request body to be sent in the API call (used for 'POST' method).
-- Output:             Returns the response from the external EB05 calculation API as a CLOB.
-- Changes:            1.0, Initial creation for API call to EB05 calculation. Created (Muskan Gupta)
------------------------------------------------
    l_ext_api_url   varchar2(4000) := 'https://case-intake.insife.cloud:5100/api/calculate_eb05';
    l_json_response clob;
    l_job_id        varchar(500);
begin
    if p_method = 'GET' then
        l_job_id := replace(
            replace(p_job_id,
                    chr(13),
                    ''),
            chr(10),
            ''
        );
            -- dbms_output.put_line('A'||l_job_id||'A');
        l_ext_api_url := l_ext_api_url
                         || '/'
                         || l_job_id;  
            -- dbms_output.put_line('A'||l_ext_api_url||'A');
        halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                                 'EB05 Ext API URL ' || l_ext_api_url);

    end if;

    dbms_lob.createtemporary(l_json_response, false); 
       
        --l_request_body:=p_request_body;
        -- Make the web service request using POST method
    apex_web_service.g_request_headers.delete;
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    l_json_response := apex_web_service.make_rest_request(
        p_url         => l_ext_api_url,
        p_http_method => p_method,
        p_body        => p_request_body
    );

    halo_db_logger.write_log('SIGNAL',
                             'HALO',
                             'EB05_STATS',
                             'EB05_STATS',
                             1,
                             'EB05 API Response '
                             || substr(l_json_response, 1, 200));

    return l_json_response;
exception
    when others then
        apex_debug.message('Error calling API: %s', sqlerrm);
        return 'Error: ' || sqlerrm;
end;
/

