-- liquibase formatted sql
-- changeset HALO:1764246487665 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generic_ai_automation_structured.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generic_ai_automation_structured.sql:null:e62e4bef7717c4246f183030814be2da95bc8281:create

create or replace procedure halo.gom_generic_ai_automation_structured (
    p_instance_id number
) is  
------------------------------------------------  
/*  Purpose:           Generic AI processing of Structured form narrative
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update (this is automatically populated by HALO)  
-- Changes:            1.0, 2024-04-11 Created (PSP)  . 
*/
------------------------------------------------   
    -- Get master ID and revision from the workflow instance ID
    l_debug                    varchar2(500) := 'Initializing..';
    l_seq                      number;
    l_master_id                number := gom_get_instance_master_id(p_instance_id);
    l_revision                 number := gom_current_prec_revision(l_master_id);  
    -- Configurations
    l_startasynccallurl        varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Initiate URL');
    l_getasyncresponseurl      varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Response URL');
    l_xapikey                  varchar2(100) := gom_decrypt(gom_get_common_profile_value('AI Prediction Endpoint', 'API Key'));
    l_payload                  clob;
    l_error                    clob;
    l_count                    number := 0;
    l_timeout                  number := 0;
    l_existingjobs             number := 0;
    l_response                 clob;
    l_jobid                    varchar2(2000);
    l_jobstatus                varchar2(2000);
    l_presignedurl             varchar2(2000);
    l_waitasyncproc            number := 0;
    l_clob                     clob;
    l_narrative                clob;
    l_mailbody                 clob;
    l_mailsubject              varchar2(1000);
    l_existingnarrative        clob;
    l_icsrcontent              clob;
    l_presigned_url_list       clob;
    l_presigned_filename_list  clob;
    l_structuredprocessingdone number;
    l_chunk                    varchar2(32767);
    l_position                 integer := 1;
    l_buffer_size              integer := 32767;
    l_modified_narrative       clob;
    type cur_typ is ref cursor;
    c                          cur_typ;
begin

    -- For each iteration of the job (runs every 2nd minute) - Check if we are still waiting for non-sync. jobs to complete 
    --select count(1) into l_existingJobs from gom_wf_task_instance 
    --where wf_task_instance_id=p_instance_id  and WF_TASK_INSTANCE_NOTES is not null;
    --HALO_DB_LOGGER.WRITE_LOG ('REST', 'HALO', NULL, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 1, 'Start call for case ' || l_master_id); 
    select
        count(1)
    into l_existingjobs
    from
        gom_textract_queue
    where
        completed is null
        and master_id = l_master_id; 
    --HALO_DB_LOGGER.WRITE_LOG ('REST', 'HALO', NULL, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 1, ' call for case for existingJobs' || l_existingJobs); 
    -- Run in first iteration only
    if l_existingjobs = 0 then
        begin
            l_debug := 'Get related narrative..';
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'Processing structured attachments',
                p_pending_jobs => null
            );

            select
                count(1)
            into l_count
            from
                gom_master_metadata
            where
                    dataelement_name = 'INCIDENT_NARRATIVE'
                and master_id = l_master_id;

            if l_count = 0 then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Processing structured attachment',
                    p_pending_jobs => null
                );

                gom_complete_wf_step_bot(p_instance_id); -- if H_1 is not found then complete this step
                return;
            end if;

            dbms_lob.createtemporary(l_modified_narrative, true);
            select
                dataelement_value
            into l_narrative
            from
                gom_master_metadata
            where
                    dataelement_name = 'INCIDENT_NARRATIVE'
                and master_id = l_master_id;
            -- Loop through chunks of the CLOB
            loop
                l_chunk := dbms_lob.substr(l_narrative, l_buffer_size, l_position);
                exit when l_chunk is null;

                -- Apply the regular expression replacement
                l_chunk := regexp_replace(l_chunk, '<[^>]*>', ' ');
                l_chunk := replace(l_chunk, '"', '');
                l_chunk := regexp_replace(l_chunk, '\s+', ' ');
                -- Apply Translation
                -- l_chunk := gom_translate_ws(l_chunk);
                -- Append to a new CLOB
                dbms_lob.append(l_modified_narrative, l_chunk);

                -- Move to the next chunk
                l_position := l_position + length(l_chunk);
            end loop;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'No attachments - just processing mail body',
                    p_pending_jobs => null
                );
        end;

        -- GOM_UPDATE_TASK_NOTES (p_instance_id => p_instance_id, p_flag => 0, p_notes => 'Narrative size before translation: ' || dbms_lob.getlength(l_narrative)/1000 || 'kb', p_pending_jobs => null);  

        --end if;

        -- For each iteration of the job (runs every 2nd minute) - Check if we are still waiting for non-sync. jobs to complete 
        --select count(1) into l_existingJobs from GOM_TEXTRACT_QUEUE where master_id = l_master_id and completed is null; 
        select
            count(1)
        into l_timeout
        from
            gom_textract_queue
        where
                master_id = l_master_id
            and created < current_timestamp - interval '600' minute; 

        -- Populate the ICSR with narrative before we send the whole (very slim) case to the AI engine..
        l_debug := 'Start processing..';
        -- Make sure that we are good to go - otherwise flag the record and notify the user in the workflow history of the record
        if
            l_startasynccallurl is not null
            and l_getasyncresponseurl is not null
            and l_xapikey is not null
        then
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 1,
                                     'Initiating call for case ' || l_master_id);
        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Please make sure that all configurations (URLs and API keys) are setup for the Prediction AI engine'
                ,
                p_pending_jobs => null
            );

            return;
        end if;

        l_debug := 'Getting counts..';

        -- Only process this part the first time if an async. call is not already made
        if l_timeout > 0 then -- Job is timed out - remove and flag error
            update gom_textract_queue
            set
                completed = current_timestamp,
                ws_response = 'No response (timeout)'
            where
                    master_id = l_master_id
                and completed is null;

            gom_complete_wf_step_bot(p_instance_id);
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'The AI automation did not yet provide a response. To re-try, route the case back to the AI step',
                p_pending_jobs => null
            );

            return;
        end if;
        --elsif l_existingJobs = 0 then 

        l_debug := 'Run new job logic..';
            -- Get the payload we want to send to the AI service
        dbms_lob.createtemporary(l_payload, false);
        l_debug := 'Build ICSR R3 Json data..';
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Pass case to NLP..',
            p_pending_jobs => null
        );

        l_modified_narrative := substr(l_modified_narrative, 1, 4000);-- created sub-string because long string narrative not accepted by API
       -- REPLACE
        l_modified_narrative := replace(l_modified_narrative, '’', '''');
        l_modified_narrative := replace(l_modified_narrative, '"', '''');
        l_modified_narrative := replace(l_modified_narrative, '''', '''');
        l_modified_narrative := replace(l_modified_narrative,
                                        chr(10),
                                        ''); -- Replaces '\n'
        l_modified_narrative := replace(l_modified_narrative,
                                        chr(13),
                                        ''); -- Replaces '\r' 

       --l_payload := ICSR_EXPORT_JSON.GET_ICSR (p_Master_ID => l_master_id, p_Revision => l_revision, p_Flavor => 0); 
        l_payload := '{'
                     || '"ICHICSR_R3": {'
                     || '"C_1-IDENT": {'
                     || '"MASTER_ID": "'
                     || to_char(l_master_id)
                     || '",'
                     || '"REVISION": "'
                     || to_char(l_revision)
                     || '",'
                     || '"C_1_1-SAFETY_REPORT_IDENTIFIER": "'
                     || to_char(l_master_id)
                     || '"'
                     || '},'
                     || '"H-SUMMARY": {'
                     || '"MASTER_ID": "'
                     || to_char(l_master_id)
                     || '",'
                     || '"REVISION": "'
                     || to_char(l_revision)
                     || '",'
                     || '"H_1-CASE_NARRATIVE": "'
                     || l_modified_narrative
                     || '",'
                     || '"H_2-REPORTER_COMMENTS_TEXT": null,'
                     || '"H_4-SENDER_COMMENTS_TEXT": null,'
                     || '"H_3-SENDER_DIAGNOSES": [],'
                     || '"H_5-REPORTER_COMMENTS": [],'
                     || '"SEQ_NUM": 1'
                     || '}'
                     || '}'
                     || '}';

       --HALO_DB_LOGGER.WRITE_LOG ('REST', 'HALO', NULL, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 1, 'payload' || l_payload ); 
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Payload size: '
                       || round(dbms_lob.getlength(l_payload) / 1000,
                                0)
                       || 'kb',
            p_pending_jobs => null
        );  

       -- Call async. endpoint 
        l_debug := 'Call rest service..';
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        apex_web_service.g_request_headers(2).name := 'x-api-key';
        apex_web_service.g_request_headers(2).value := l_xapikey;
        l_debug := 'Process response..';
        l_response := apex_web_service.make_rest_request(
            p_url         => l_startasynccallurl,
            p_body        => l_payload,
            p_http_method => 'POST'
        );

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 4,
                                     'Call to AI service '
                                     || l_startasynccallurl
                                     || ' failed with response '
                                     || l_response
                                     || ' - '
                                     || apex_web_service.g_status_code);

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'The AI automation failed to initiate the AI job (Error details: '
                           || substr(l_response, 1, 100)
                           || '). ',
                p_pending_jobs => 1
            );  
        -- Process response
        else
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 1,
                                     'Call to AI service '
                                     || l_startasynccallurl
                                     || '  with response '
                                     || l_response
                                     || ' - '
                                     || apex_web_service.g_status_code);

            begin
                with json as (
                    select
                        l_response
                    from
                        dual
                )
                select
                    jt."JobId"
                into l_jobid
                from
                    json so,
                    json_table ( so.l_response, '$' 
                    -- #### Update this section to read the appropriate JSON parameters with the job ID! ####
                            columns (
                                "JobId" path '$."JobId"'
                            )
                        )
                    as jt;

            end;

        end if;

        -- Save the job ID - we will use this to query for a response in next iteration
        if l_jobid is not null then
            l_debug := 'Store jobid..';
            insert into gom_textract_queue (
                jobid,
                created,
                completed,
                master_id,
                ws_response
            ) values ( l_jobid,
                       current_date,
                       null,
                       l_master_id,
                       l_response ); 
            -- Flag that we now have a job and should not close this workflow task yet 
            l_waitasyncproc := 1;
        end if; 
        -- end if; 
    end if;
    --------------------------------------
    -- Process pending response for this record - if present - otherwise just complete
    --------------------------------------
    select
        max(jobid)
    into l_jobid
    from
        gom_textract_queue
    where
        completed is null
        and master_id = l_master_id;

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'Start processing for JOb ID ' || l_jobid,
        p_pending_jobs => 1
    );

    if l_jobid is not null then
        l_debug := 'Process existing job..';
        -- Call response endpoint
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'content-type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        apex_web_service.g_request_headers(2).name := 'x-api-key';
        apex_web_service.g_request_headers(2).value := l_xapikey;
        l_payload := '{"JobId":'
                     || '"'
                     || l_jobid
                     || '"}';
        l_response := apex_web_service.make_rest_request(
            p_url         => l_getasyncresponseurl,
            p_body        => l_payload,
            p_http_method => 'POST'
        );

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 4,
                                     'Call to AI service (get response) '
                                     || l_getasyncresponseurl
                                     || ' failed with response '
                                     || l_response
                                     || ' - '
                                     || apex_web_service.g_status_code); 
        -- Process response
        else
            l_debug := 'Process response..';
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 1,
                                     'Call to AI service (get response) completed - '
                                     || l_getasyncresponseurl
                                     || '. Response: '
                                     || l_response);

            begin
                with json as (
                    select
                        l_response
                    from
                        dual
                )
                select
                    status,
                    presignedurl
                into
                    l_jobstatus,
                    l_presignedurl
                from
                    json_table ( l_response, '$'
                        columns (
                            status varchar2 path '$."status"',
                            presignedurl varchar2 path '$."presignedUrl"'
                        )
                    );

            end;

        end if;

        if
            l_jobstatus = 'finished' /*Add relevant response parameter here! */
            and l_jobid is not null
        then
            l_debug := 'Job finished..';
            l_clob := gom_download_url_object_clob(p_object_url => l_presignedurl);
            -- Add the response into the queue table
            update gom_textract_queue
            set
                ws_response = l_response
            where
                jobid = l_jobid;

            begin
                l_debug := 'Detailed response processing (do each line)..';
                begin
                    select
                        max(seq1)
                    into l_seq
                    from
                        gom_master_metadata
                    where
                            master_id = l_master_id
                        and master_revision = l_revision;

                    if l_seq is null then
                        l_seq := 0;
                    end if;
                end;

                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Insert metadata..',
                    p_pending_jobs => null
                );  

                -----------------------------------------------------
                -- Process the response and insert into HALO!
                for c_rec in (
                    select
                        *
                    from
                        json_table ( l_clob, '$[*]'
                            columns (
--                                case_id NUMBER PATH '$.ID',
                                master_id number path '$.MASTER_ID',
                                create_time timestamp path '$.CREATE_TIME',
                                dataelement_id number path '$.DATAELEMENT_ID',
                                dataelement_name varchar2 ( 255 ) path '$.DATAELEMENT_NAME',
                                score number path '$.SCORE',
                                score_type number path '$.SCORE_TYPE',
                                verified_state number path '$.VERIFIED_STATE',
                                verified_by_user varchar2 ( 500 ) path '$.VERIFIED_BY_USER',
                                reason_description clob path '$.REASON_DESCRIPTION',
                                reason_id number path '$.REASON_ID',
                                master_revision number path '$.MASTER_REVISION',
                                seq1 number path '$.SEQ1',
                                seq2 number path '$.SEQ2',
                                dataelement_value varchar2 ( 255 ) path '$.DATAELEMENT_VALUE',
                                confidence_score number path '$.CONFIDENCE_SCORE'
                            )
                        )
                ) loop
                    insert into gom_master_metadata (
                        master_id,
                        create_time,
                        dataelement_id,
                        dataelement_name,
                        score,
                        score_type,
                        verified_state,
                        verified_by_user,
                        reason_description,
                        reason_id,
                        master_revision,
                        seq1,
                        seq2,
                        dataelement_value,
                        confidence_score
                    ) values ( l_master_id,  -- Use the current record id if nothing is provided by the API
                               c_rec.create_time,
                               c_rec.dataelement_id,
                               c_rec.dataelement_name,
                               c_rec.score,
                               c_rec.score_type, -- 1 = confidence, 2 = quality issuse / validation errors, 3 = extensions
                               c_rec.verified_state,
                               c_rec.verified_by_user,
                               c_rec.reason_description,
                               c_rec.reason_id,
                               nvl(c_rec.master_revision, l_revision), -- Use the current record revision if nothing is provided by the API
                               c_rec.seq1 + l_seq,
                               c_rec.seq2 + l_seq,
                               dbms_lob.substr(c_rec.dataelement_value, 3500, 1),
                               c_rec.confidence_score );

                end loop;
                -----------------------------------------------------
                -- Mark the job as complete
                update gom_textract_queue
                set
                    completed = current_date
                where
                    jobid = l_jobid;

                l_waitasyncproc := 0;
                l_existingjobs := 0;
            exception
                when others then
                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 4,
                                             'Failed to process the response for jobId '
                                             || l_jobid
                                             || '. '
                                             || sqlerrm
                                             || ' '
                                             || l_debug
                                             || '. '
                                             || dbms_utility.format_error_backtrace); 
                    -- Flag the record as in error and stop future processing until user interferes (show basic error message to the end user)
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => 'The AI automation failed to process the AI response (Details: '
                                   || l_response
                                   || ') ',
                        p_pending_jobs => 1
                    );

                    return;
            end;

        end if;  

        -- Complete if we are not still awating async. processing
        if
            l_waitasyncproc = 0
            and l_existingjobs = 0
        then   
            -- Complete the automation step (workflow task) in HALO 
            gom_complete_wf_step_bot(p_instance_id);  -- No need to mark completion in the workflow history. This is done by the halobot framework.
        end if; 
        -- Add check of the creation date 
        select
            count(1)
        into l_existingjobs
        from
            gom_textract_queue
        where
                master_id = l_master_id
            and completed is null
            and created < current_date - 1;

        if l_existingjobs > 0 then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'The AI engine is not responding currently - please re-run the step once the AI engine is again available'
                ,
                p_pending_jobs => null
            );
        end if;

    end if;

exception
    when others then
        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_STRUCTURED', 4,
                                 'Failed to process the response for jobId '
                                 || l_jobid
                                 || '. '
                                 || sqlerrm
                                 || ' (at '
                                 || l_debug
                                 || ')'
                                 || '. '
                                 || dbms_utility.format_error_backtrace);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'The AI automation failed to process the case - please refer to the system error log for further details.'
            ,
            p_pending_jobs => null
        );

end;
/

