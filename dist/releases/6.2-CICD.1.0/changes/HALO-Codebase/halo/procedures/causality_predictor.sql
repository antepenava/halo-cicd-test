-- liquibase formatted sql
-- changeset HALO:1764246453956 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\causality_predictor.sql
-- sqlcl_snapshot src/database/halo/procedures/causality_predictor.sql:null:e7ece40eedce0f9fcd00ae6272ddbad7c368bd73:create

create or replace procedure halo.causality_predictor (
    p_json_input   in clob,
    p_api_response out clob
) as

    l_http_request  utl_http.req;
    l_http_response utl_http.resp;
    l_ext_url       varchar2(4000) := 'https://case-intake.insife.cloud:8800/predict';
    l_api_key       varchar2(4000) := 'abnfluUDPpmRNgsfdGoJHOIvjhmVyPolzrlefmlGLILYczFKJjVjCLNZqWbOAgBq';
    l_response_text clob;
    l_buffer        varchar2(32767);
    l_json_response clob;
    l_error         varchar2(4000);
    l_master_id     varchar2(4000);
    l_revision      varchar2(4000);
    p_instance_id   varchar2(4000);
    l_source        varchar2(4000);
    l_jobid         varchar2(4000);
    p_status        number;
begin
    -- Clear previous headers and set new headers for the request
    apex_web_service.g_request_headers.delete;
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'x-api-key';
    apex_web_service.g_request_headers(2).value := l_api_key;

    -- Make the API call
    l_json_response := apex_web_service.make_rest_request(
        p_url         => l_ext_url,
        p_http_method => 'POST',
        p_body        => p_json_input -- Passing the input JSON as the body
    );

    -- Log the response and details
    halo_db_logger.write_log('OPEN FDA',
                             'HALO',
                             'GOM_SIGNAL_FROM_EXT_SRC',
                             'GOM_SIGNAL_FROM_EXT_SRC',
                             1,
                             'json_response :'
                             || l_json_response
                             || l_master_id
                             || chr(10)
                             || 'REVISION:'
                             || l_revision);

    -- Check if the response status is not successful (200 or 202)
    if apex_web_service.g_status_code not in ( 200, 202 ) then
        -- Update task notes in case of failure
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => l_source
                       || ' - Failed to get results for job ID '
                       || l_jobid,
            p_pending_jobs => 0
        );

        -- Log the error details
        l_error := 'ERROR: While posting to Open FDA URL. JSON REQUEST:'
                   || l_ext_url
                   || chr(13)
                   || chr(10)
                   || 'JSON RESPONSE:'
                   || l_json_response
                   || sqlerrm
                   || chr(13)
                   || chr(10)
                   || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('OPEN FDA',
                                 'HALO',
                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                 4,
                                 l_master_id
                                 || chr(10)
                                 || 'REVISION:'
                                 || l_revision
                                 || 'ERROR:'
                                 || l_error);

        -- Update task notes again in case of error
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => l_source || ' - Error occurred while invoking API',
            p_pending_jobs => 0
        );

        p_status := 1;
        return;
    end if;

    -- If successful, set the API response
    p_api_response := l_json_response;
exception
    when others then
        -- Log unhandled exception details
        halo_db_logger.write_log('OPEN FDA',
                                 'HALO',
                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                 'GOM_SIGNAL_FROM_EXT_SRC',
                                 4,
                                 'Unhandled Exception; Input params:'
                                 || l_master_id
                                 || chr(10)
                                 || 'REVISION:'
                                 || l_revision
                                 || 'Response:'
                                 || l_json_response);

        raise;
end;
/

