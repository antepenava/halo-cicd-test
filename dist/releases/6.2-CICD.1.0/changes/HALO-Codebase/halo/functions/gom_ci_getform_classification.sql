-- liquibase formatted sql
-- changeset HALO:1764243453288 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_getform_classification.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_getform_classification.sql:null:8272a780f6c90c6e4298f643d8097f190bd37281:create

create or replace function halo.gom_ci_getform_classification (
    p_object_store_ref_key in varchar2,
    p_document_text        in clob,
    form_config            in clob
) return clob is

    p_content_json_response clob;
---------------------------------------------------------------------- 
-- Purpose:             This will return the json for getform configuartion
-- Input/Output:       
-- Version:            1.0, 2024-02-07 
-- Changes:            1.0, Created (ARYAN GOEL) 
----------------------------------------------------------------------- 
    webservice_url_content  varchar2(2000) := 'https://case-intake.insife.cloud/api/getformclassification/';
    authorization_key       varchar2(2000) := 'Basic QVBJVVNFUjpscWJSbDJicHNnQ09EY0hSbHN3dUo2ZHRoV1pLMg==';
    l_content_json_request  clob;
begin
    -- Call GOM_CI_FORM_GROUP_CONFIGURATION to get the CI form group configuration

    -- Prepare the request JSON object including presigned_url, document_text, and CI configuration
    l_content_json_request :=
        json_object(
            'presigned_url' value gom_s3_presigned_url(p_object_store_ref_key)
        format json,
                    'document_text' value p_document_text,
                    'form_group_configs' value form_config
        format json);

    dbms_output.put_line(l_content_json_request);

    --HALO_DB_LOGGER.WRITE_LOG('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_GETFORM_CLASSIFICATION', 1, 'JSON REQUEST: ' || l_content_json_request);
    -- Make the REST request
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'Authorization';
    apex_web_service.g_request_headers(2).value := authorization_key;
    p_content_json_response := apex_web_service.make_rest_request(
        p_url         => webservice_url_content,
        p_http_method => 'POST',
        p_body        => l_content_json_request
    );

    -- Log JSON response
    halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_GETFORM_CLASSIFICATION', 1,
                             'JSON RESPONSE: ' || p_content_json_response);

    return p_content_json_response;
exception
    when others then
        -- Log exception
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'PDF_EXTRACTION',
                                 'GOM_CI_GETFORM_CLASSIFICATION',
                                 4,
                                 'Unexpected Error in GOM_CI_GETFORM_CLASSIFICATION: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());
end gom_ci_getform_classification;
/

