-- liquibase formatted sql
-- changeset HALO:1764246099764 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_textract_ws_async_get.sql
-- sqlcl_snapshot src/database/halo/functions/gom_textract_ws_async_get.sql:null:7c8ce9b9f1de5e166ad5f055be0287745aad2d46:create

create or replace function halo.gom_textract_ws_async_get (
    p_jobid     varchar2,
    p_file_name varchar2,
    p_folder    in varchar2 default null,
    p_master_id number
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the AWS Textract microservice to get the result of an async. operation (PDF extraction) 
-- Input/Output:       jobID to get result from, Output: Textract result json
-- Version:            1.0, 2021-02-27 API Key added (PSP) 
------------------------------------------------ 
    url         varchar2(4000) := gom_get_common_profile_value('Textract', 'URL')
                          || '/getdocumenttextdetection';
    name        varchar2(4000);
    document    clob;
    json        clob;
    l_input     clob;
    l_file_name varchar2(4000);
    l_filename  varchar2(4000);
begin
    select
        regexp_substr(p_file_name, '[^/]+$', 1, 1)
    into l_file_name
    from
        dual;

--        dbms_output.put_line(p_file_name);
    l_filename := substr(l_file_name,
                         1,
                         instr(l_file_name, '.', -1) - 1)
                  || '_'
                  || p_master_id
                  || substr(l_file_name,
                            instr(l_file_name, '.', -1));

--                dbms_output.put_line(l_filename);
    l_input := '{"Job_Id": "'
               || p_jobid
               || '", "file_name": "'
               || l_filename
               || '", "folder_name": "'
               || p_folder
               || '"}';

    dbms_lob.createtemporary(json, false);
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'x-api-key';
    apex_web_service.g_request_headers(1).value := gom_decrypt(gom_get_common_profile_value('Textract', 'API Key'));

    apex_web_service.g_request_headers(2).name := 'content-type';
    apex_web_service.g_request_headers(2).value := 'application/json';
    json := apex_web_service.make_rest_request(
        p_url         => url,
        p_body        => l_input,
        p_http_method => 'POST'
    );

    return json;
exception
    when others then
        return
            json_object(
                'ERROR' value 'GOM_TEXTRACT_WS: Retrieving data from Comprehend WS failed '
                              || ' failed. Details: '
                              || substr(sqlerrm, 1, 2000)
            );
end;
/

