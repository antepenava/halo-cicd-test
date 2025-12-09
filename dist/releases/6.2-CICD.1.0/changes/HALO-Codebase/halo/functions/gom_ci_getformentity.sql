-- liquibase formatted sql
-- changeset HALO:1764243453510 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_getformentity.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_getformentity.sql:null:b718487a5cec3effa0b277518a2b054bf0df7eed:create

create or replace function halo.gom_ci_getformentity (
    p_presigned_url   in varchar2,
    p_language_code   in varchar2,
    p_form_name       in varchar2,
    p_form_config     in clob,
    p_textract_data   in clob,
    p_output_filename in varchar2,
    p_output_url      in varchar2
) return clob is

    p_content_json_response clob := '{}';
    --l_textract_config CLOB;

---------------------------------------------------------------------- 
-- Purpose:             This will return the json for getentity api
-- Input/Output:       
-- Version:            1.0, 2024-02-07 
-- Changes:            1.0, Created (ARYAN GOEL) 
----------------------------------------------------------------------- 
    webservice_url_content  varchar2(2000) := 'https://case-intake.insife.cloud/api/getentity/';
    authorization_key       varchar2(2000) := 'Basic QVBJVVNFUjpscWJSbDJicHNnQ09EY0hSbHN3dUo2ZHRoV1pLMg==';
    l_content_json_request  clob;
    l_form_config           clob;
    l_url                   clob;
    l_doc                   clob;
begin
    halo_db_logger.write_log('CI', 'HALO', 'GOM_CI_GETFORMENTITY', 'GOM_CI_GETFORMENTITY', 1,
                             'presigned_url: ' || p_presigned_url);
    --HALO_DB_LOGGER.WRITE_LOG('CI', 'HALO', 'GOM_CI_GETFORMENTITY', 'GOM_CI_GETFORMENTITY', 1, 'p_language_code: ' || p_language_code);
    --HALO_DB_LOGGER.WRITE_LOG('CI', 'HALO', NULL, 'GOM_CI_GETFORMENTITY', 1, 'form_config: ' || p_form_config);
   -- DBMS_OUTPUT.PUT_LINE(l_content_json_request);
    -- HALO_DB_LOGGER.WRITE_LOG('CI', 'HALO', 'GOM_CI_GETFORMENTITY', 'GOM_CI_GETFORMENTITY', 1, 'p_language_code: ' || p_language_code);
    l_form_config := remove_control_characters(p_form_config);
    select
        json_object(
            'presigned_url' value p_presigned_url
        format json,
            'language_code' value p_language_code,
            'form_name' value p_form_name,
            'form_config' value l_form_config
        format json,
            'textract_data' value p_textract_data
        format json,
                    'output_filename' value p_output_filename,
            'output_url' value p_output_url
        format json returning clob)
    into l_content_json_request
    from
        dual;
        --DBMS_OUTPUT.PUT_LINE(l_content_json_request);

       -- HALO_DB_LOGGER.WRITE_LOG('CI', 'HALO', 'GOM_CI_GETFORMENTITY', 'GOM_CI_GETFORMENTITY', 1, 'JSON REQUEST : '|| SUBSTR(l_content_json_request,1,4000));

    -- Make the REST request
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'Authorization';
    apex_web_service.g_request_headers(2).value := authorization_key;
    apex_web_service.g_request_headers(3).name := 'Accept';
    apex_web_service.g_request_headers(3).value := 'application/json';
    -- apex_web_service.g_request_headers(4).name := 'User-Agent';
    -- apex_web_service.g_request_headers(4).value := 'MyApp/1.0';
    p_content_json_response := apex_web_service.make_rest_request(
        p_url         => webservice_url_content,
        p_http_method => 'POST',
        p_body        => l_content_json_request
    );

    --DBMS_OUTPUT.PUT_LINE(apex_web_service.g_status_code);
    if apex_web_service.g_status_code = 200 then
        l_url := replace(
            gom_s3_presigned_url('Response/' || p_output_filename),
            '"',
            ''
        );
        --SELECT GOM_S3_PRESIGNED_URL('Response/' || p_output_filename) into l_url FROM dual;
        --DBMS_OUTPUT.PUT_LINE(l_url);
        l_doc := gom_download_url_object_clob(p_object_url => l_url);        
        --DBMS_OUTPUT.PUT_LINE(l_doc);
    else 
        --DBMS_OUTPUT.PUT_LINE(SQLERRM);
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'GOM_CI_GETFORMENTITY',
                                 'GOM_CI_GETFORMENTITY',
                                 4,
                                 'ERROR GOM_CI_GETFORMENTITY: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());
    end if;

    -- Log JSON response
    halo_db_logger.write_log('CI', 'HALO', 'GOM_CI_GETFORMENTITY', 'GOM_CI_GETFORMENTITY', 1,
                             'GET JSON RESPONSE SUCCESSFULLY');
    return l_doc;
exception
    when others then
        -- Log exception
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'GOM_CI_GETFORMENTITY',
                                 'GOM_CI_GETFORMENTITY',
                                 4,
                                 'Unexpected Error in GOM_CI_GETFORMENTITY: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());

        return p_content_json_response;
end gom_ci_getformentity;
/

