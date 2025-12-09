-- liquibase formatted sql
-- changeset HALO:1764246099631 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_textract_ws.sql
-- sqlcl_snapshot src/database/halo/functions/gom_textract_ws.sql:null:bb5e1e7a6bc3fedbea70490f92f32ed150c2aabc:create

create or replace function halo.gom_textract_ws (
    p_object    in varchar2,
    p_file_name in varchar2,
    p_folder    in varchar2 default null,
    p_master_id in number
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the AWS Textract microservice 
-- Input/Output:       Object (S3) to analyze, Output: JSON with textract output
-- Version:            1.0, 2021-02-27 API Key added (PSP) 
--                     2.0, 2023-04-20 Re-written to use apex http call method (general improvement) (PSP)
------------------------------------------------ 
    l_url       varchar2(4000) := gom_get_common_profile_value('Textract', 'URL')
                            || '/textract';
    l_name      varchar2(4000);
    l_document  clob;
    l_json      clob;
    l_input     clob;
    l_bucket    varchar2(500);
    l_string    varchar2(32767);
    l_file_name varchar2(4000);
    l_filename  varchar2(4000);
begin 

--    l_bucket := p_folder; 

    -- Use default bucket if nothing else is provided 
    if l_bucket is null then
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
    end if;
    dbms_lob.createtemporary(l_json, false);
    dbms_lob.createtemporary(l_input, false);
    select
        regexp_substr(p_file_name, '[^/]+$', 1, 1)
    into l_file_name
    from
        dual;

    dbms_output.put_line(p_file_name);
    l_filename := substr(l_file_name,
                         1,
                         instr(l_file_name, '.', -1) - 1)
                  || '_'
                  || p_master_id
                  || substr(l_file_name,
                            instr(l_file_name, '.', -1));

    l_input := '{"presigned_url": '
               || p_object
               || ', "file_name": "'
               || l_filename
               || '", "folder_name": "'
               || p_folder
               || '"}';

    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'user-agent';
    apex_web_service.g_request_headers(1).value := 'mozilla/4.0';
    apex_web_service.g_request_headers(2).name := 'x-api-key';
    apex_web_service.g_request_headers(2).value := gom_decrypt(gom_get_common_profile_value('Textract', 'API Key'));

    apex_web_service.g_request_headers(3).name := 'content-type';
    apex_web_service.g_request_headers(3).value := 'application/json';
    l_json := apex_web_service.make_rest_request(
        p_url              => l_url,
        p_body             => l_input,
        p_transfer_timeout => 60,
        p_http_method      => 'POST'
    );

    return l_json;
exception
    when others then
        return
            json_object(
                'ERROR' value 'GOM_TEXTRACT_WS: Retrieving data from Comprehend WS failed '
                              || ' failed. Details: '
                              || substr(sqlerrm
                                        || '. '
                                        || utl_http.get_detailed_sqlerrm, 1, 2000)
            );
end;
/

