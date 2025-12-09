-- liquibase formatted sql
-- changeset HALO:1764243450436 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_openai_response.sql
-- sqlcl_snapshot src/database/halo/functions/get_openai_response.sql:null:7064cefb1950b7622c63de03a04f72741ff6c6cb:create

create or replace function halo.get_openai_response (
    p_text      in clob,
    p_master_id in number default 0
) return clob is
------------------------------------------------ 
-- Purpose:            Calls the OPENAI microservice to get the result. 
-- Input/Output:       jobID to retrieve result for, Output: result from OPENAI
-- Version:            1.0, 2024-12-02 (ABNISH KUMAR) 
------------------------------------------------ 
    l_debug               varchar2(500) := 'Initializing..';
    l_startasynccallurl   varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Initiate URLV3'); -- AI Prediction Endpoint Initiate URL
    l_getasyncresponseurl varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Response URLV3'); -- AI Prediction Endpoint Response URL
    l_xapikey             varchar2(1000) := gom_decrypt(gom_get_common_profile_value('AI Prediction Endpoint', 'API Key')); -- AI Prediction API Key
    l_payload             clob;
    l_jobid               varchar2(2000);
    l_response            clob;
    l_max_wait_time       int := 600; -- Maximum wait time in seconds 
    l_wait_time           int := 10; -- Wait time between checks in seconds
    l_elapsed_time        int := 0; -- Variable to track elapsed time
begin
    -- Construct payload for initiating AI job using the provided CLOB text
    l_payload := '{"text": "'
                 || to_char(p_text)
                 || '"}';
    -- Initialize request headers
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'Authorization';
    apex_web_service.g_request_headers(2).value := l_xapikey;
    -- Call async endpoint to initiate AI job
    l_debug := 'Calling REST service to initiate AI job...';
    l_response := apex_web_service.make_rest_request(
        p_url         => l_startasynccallurl,
        p_body        => l_payload,
        p_http_method => 'POST'
    );
    -- Check for successful response
    if apex_web_service.g_status_code not in ( 200, 202 ) then
        halo_db_logger.write_log('REST', 'HALO', null, 'openai_get_response', 4,
                                 'Call to AI service '
                                 || l_startasynccallurl
                                 || ' failed with response '
                                 || l_response
                                 || ' - '
                                 || apex_web_service.g_status_code);

        return l_response; -- Return the error response
    else
        -- Extract JobId from response JSON
        begin
            select
                jt."JobId"
            into l_jobid
            from
                    json_table ( l_response, '$'
                        columns (
                            "JobId" path '$."JobId"'
                        )
                    )
                as jt;

            if
                p_master_id > 0
                and l_jobid is not null
            then
                insert into gom_textract_queue (
                    jobid,
                    created,
                    completed,
                    master_id,
                    ws_response
                ) values ( l_jobid,
                           current_date,
                           null,
                           p_master_id,
                           l_response );

            end if;

        exception
            when others then
                halo_db_logger.write_log('REST', 'HALO', null, 'openai_get_response', 4,
                                         'Error extracting JobId from response: ' || sqlerrm);

                return 'Error extracting JobId'; -- Return error message
        end;
    end if;
    -- If JobID exists, start polling for response
    if l_jobid is not null then
        l_debug := 'Processing existing job...';
        -- Loop until response is received or maximum wait time is reached
        while l_elapsed_time < l_max_wait_time loop
            -- Prepare payload for second API call
            l_payload := '{"JobId": "'
                         || l_jobid
                         || '"}';
            --DBMS_OUTPUT.PUT_LINE(l_payload);
            -- Get async response
            l_response := apex_web_service.make_rest_request(
                p_url         => l_getasyncresponseurl,
                p_body        => l_payload,
                p_http_method => 'POST'
            );
            -- Check if response is successful
            if apex_web_service.g_status_code in ( 200, 202 ) then
                -- Check if the response contains "state": "SUCCESS"
                --DBMS_OUTPUT.PUT_LINE(substr(l_response,1,1000));
                if l_response like '%"state":"SUCCESS"%' then
                    if
                        p_master_id > 0
                        and l_jobid is not null
                    then  
                        -- Mark the job as complete
                        update gom_textract_queue
                        set
                            completed = current_date,
                            ws_response = l_response
                        where
                            jobid = l_jobid;

                    end if;
                -- Return the response as we successfully got the result
                    return l_response;
                else
                    -- Log if status is not "completed" and wait for next check
                    halo_db_logger.write_log('INFO', 'HALO', null, 'openai_get_response', 1,
                                             'AI job not completed yet. Retrying in '
                                             || l_wait_time
                                             || ' seconds...');
                    -- Wait for the specified time interval before polling again
                    dbms_lock.sleep(l_wait_time);
                    l_elapsed_time := l_elapsed_time + l_wait_time;
                end if;
            else
                -- Log the failure and wait for the next check
                halo_db_logger.write_log('INFO', 'HALO', null, 'openai_get_response', 1,
                                         'AI job response failed with status: ' || apex_web_service.g_status_code);
                -- Wait for the specified time interval before polling again
                dbms_lock.sleep(l_wait_time);
                l_elapsed_time := l_elapsed_time + l_wait_time;
            end if;

        end loop;
        -- If maximum wait time is reached without success
        halo_db_logger.write_log('ERROR', 'HALO', null, 'openai_get_response', 4,
                                 'Max wait time reached. AI job response not received.');
        return 'Max wait time reached without response'; -- Return a message if max wait time is reached
    else
        return 'Job ID is null'; -- Return a message if Job ID extraction failed
    end if;

exception
    when others then
        halo_db_logger.write_log('ERROR', 'HALO', null, 'openai_get_response', 4,
                                 'Error: ' || sqlerrm);
        -- Additional error handling if needed
        return 'Error during AI job process'; -- Return a general error message
end;
/

