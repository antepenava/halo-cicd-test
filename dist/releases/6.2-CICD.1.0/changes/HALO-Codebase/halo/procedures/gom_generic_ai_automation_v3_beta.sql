-- liquibase formatted sql
-- changeset HALO:1764324933019 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generic_ai_automation_v3_beta.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generic_ai_automation_v3_beta.sql:null:dae094327b6d1a476e124f3ff60712d550121311:create

create or replace procedure halo.gom_generic_ai_automation_v3_beta (
    p_instance_id number
) is
    ------------------------------------------------ 
    -- Purpose:            This proc extract entity and update in GOM_MASTER_METADATA. 
    -- GOM_MASTER_METADATA table is used for case creation and Anotate document
    -- Version:            1.0, 2024-12-06 (ABNISH KUMAR) 
    ------------------------------------------------ 
    l_master_id           number := gom_get_instance_master_id(p_instance_id);
    l_revision            number := gom_current_prec_revision(l_master_id);
    l_startasynccallurl   varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Initiate URLV3');
    l_getasyncresponseurl varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Response URLV3');
    l_xapikey             varchar2(1000) := gom_decrypt(gom_get_common_profile_value('AI Prediction Endpoint', 'API Key'));
    l_mailbody            clob;
    l_mailsubject         varchar2(1000);
    l_narrative           clob;
    l_unstructured_count  number;
    l_existingjobs        number;
    l_count               number;
    l_timeout             number := 0;
    l_response            clob;
    l_payload             clob;
    l_jobid               varchar2(2000);
    type cur_typ is ref cursor;
    c                     cur_typ;
begin
 -- For each iteration of the job (runs every 2nd minute) - Check if we are still waiting for non-sync. jobs to complete 
    select
        count(1)
    into l_existingjobs
    from
        gom_textract_queue
    where
            master_id = l_master_id
        and completed is null; 
    
    -- Initializing task notes
    halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 2,
                             'Started  for master id' || l_master_id);

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => null,
        p_notes        => 'Initiated processing..',
        p_pending_jobs => null
    );

    if l_existingjobs > 0 then
        select
            count(1)
        into l_timeout
        from
            gom_textract_queue
        where
                master_id = l_master_id
            and created < current_timestamp - interval '600' minute;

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
                p_flag         => null,
                p_notes        => 'The AI automation did not yet provide a response. To re-try, route the case back to the AI step',
                p_pending_jobs => null
            );

            return;
        end if;

    end if;

    -- Initialize request headers
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name := 'Authorization';
    apex_web_service.g_request_headers(2).value := l_xapikey;
    if l_existingjobs = 0 then
        if
            l_startasynccallurl is not null
            and l_getasyncresponseurl is not null
            and l_xapikey is not null
        then
            halo_db_logger.write_log('Unstructured', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 1,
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
        -- Fetch the mail body and subject
        begin
            select
                master_contents,
                master_title
            into
                l_mailbody,
                l_mailsubject
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = l_master_id;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'No mail body to process..',
                    p_pending_jobs => 0
                );

                dbms_output.put_line('Error  ' || sqlerrm);
        end;

        -- Create a temporary CLOB for the narrative
        dbms_lob.createtemporary(l_narrative, false);
        -- Append mail subject and body if available
        if l_mailsubject is not null then
            dbms_lob.append(l_narrative,
                            regexp_replace(l_mailsubject, '<[^>]*>', ' '));
        end if;

        if l_mailbody is not null then
            dbms_lob.append(l_narrative,
                            regexp_replace(l_mailbody, '<[^>]*>', ' '));
        end if;
        -- Check and process unstructured attachments
        select
            count(1)
        into l_unstructured_count
        from
            gom_attachment
        where
                master_id = l_master_id
            and revision = l_revision
            and ( reference_notes is null
                  or reference_notes = 0 )
            and related_narrative is not null;

        halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 2,
                                 'unstructured_count Count:  ' || l_unstructured_count);

        if l_unstructured_count > 0 then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Processing unstructured attachments',
                p_pending_jobs => null
            );

            for rec in (
                select
                    related_narrative,
                    title
                from
                    gom_attachment
                where
                        master_id = l_master_id
                    and revision = l_revision
                    and lower(keywords) like '%unstructured%'
                    and related_narrative is not null
                order by
                    dbms_lob.getlength(related_narrative) desc
                fetch first 3 rows only
            ) loop
                dbms_lob.append(l_narrative,
                                chr(10));
                dbms_lob.append(l_narrative, ' -------- '
                                             || rec.title
                                             || ' --------- ');
                dbms_lob.append(l_narrative, rec.related_narrative);
            end loop;

        end if;
        -- Translate narrative if available
        if l_narrative is not null then
            begin
                l_narrative := replace(
                    replace(
                        dbms_lob.substr(l_narrative, 32767, 1),
                        chr(10),
                        ''
                    ),
                    chr(13),
                    ''
                );
                --l_narrative := gom_translate_ws(l_narrative);

                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Narrative-size after translation: '
                               || dbms_lob.getlength(l_narrative) / 1000
                               || 'kb',
                    p_pending_jobs => null
                );

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => null,
                        p_notes        => 'Translation not available - keeping original narrative',
                        p_pending_jobs => null
                    );
            end;
        end if;
        
        -- removing double quotes
        l_narrative := replace(l_narrative, '"', '');
        -- Get OpenAI response and process JSON

        begin
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'pass payload to nlp..',
                p_pending_jobs => 0
            );
            
            --l_response := get_openai_response(to_char(l_narrative));
            l_payload := '{"text": "'
                         || to_char(l_narrative)
                         || '"}';
            halo_db_logger.write_log('REST',
                                     'HALO',
                                     null,
                                     'openai_get_response',
                                     4,
                                     'Call to AI service '
                                     || l_startasynccallurl
                                     || ' Request payload'
                                     || substr(l_payload, 1, 1000));

            l_response := apex_web_service.make_rest_request(
                p_url         => l_startasynccallurl,
                p_body        => l_payload,
                p_http_method => 'POST'
            );

            if apex_web_service.g_status_code not in ( 200, 202 ) then
                halo_db_logger.write_log('REST',
                                         'HALO',
                                         null,
                                         'openai_get_response',
                                         4,
                                         'Call to AI service '
                                         || l_startasynccallurl
                                         || ' failed with response '
                                         || substr(l_response, 1, 1000)
                                         || ' - '
                                         || apex_web_service.g_status_code);
            else
            -- Extract JobId from response JSON
                begin
                    halo_db_logger.write_log('REST',
                                             'HALO',
                                             null,
                                             'openai_get_response',
                                             4,
                                             'Call to AI service '
                                             || l_startasynccallurl
                                             || ' success with response '
                                             || substr(l_response, 1, 1000)
                                             || ' - '
                                             || apex_web_service.g_status_code);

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
             -- Save the job ID - we will use this to query for a response in next iteration
                    if l_jobid is not null then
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

                    end if;

                exception
                    when others then
                        halo_db_logger.write_log('REST', 'HALO', null, 'openai_get_response', 4,
                                                 'Error extracting JobId from response: ' || sqlerrm);
                end;
            end if;

            halo_db_logger.write_log('Unstructured',
                                     'HALO',
                                     'GOM_GENERIC_AI_AUTOMATION_V3_BETA',
                                     'GOM_GENERIC_AI_AUTOMATION_V3_BETA',
                                     2,
                                     'Response:  '
                                     || substr(l_response, 1, 1000));

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'No mail body to process..',
                    p_pending_jobs => 0
                );

                halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 'GOM_GENERIC_AI_AUTOMATION_V3_BETA'
                , 2,
                                         'Error  ' || sqlerrm);

                return;
        end;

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

    if l_jobid is not null then
        l_payload := '{"JobId": "'
                     || l_jobid
                     || '"}';
        l_response := apex_web_service.make_rest_request(
            p_url         => l_getasyncresponseurl,
            p_body        => l_payload,
            p_http_method => 'POST'
        );

        -- Check if response is successful
        if apex_web_service.g_status_code in ( 200, 202 ) then
            -- Check if the response contains "status": "completed"
            if l_response like '%"status":"completed"%' then
                -- Parse and process the response
                for c_rec in (
                    select
                        *
                    from
                        json_table ( l_response, '$.result[*]'
                            columns (
                                dataelement_name varchar2 ( 255 ) path '$.DATAELEMENT_NAME',
                                dataelement_value clob path '$.DATAELEMENT_VALUE',
                                score number path '$.SCORE',
                                score_type number path '$.SCORE_TYPE',
                                seq1 number path '$.SEQ1',
                                seq2 number path '$.SEQ2',
                                confidence_score number path '$.CONFIDENCE_SCORE'
                            )
                        )
                ) loop
                    -- Insert data into GOM_MASTER_METADATA table
                    begin
                        -- Clean up SEQ2 (replace '-' and trim spaces)
                        c_rec.seq2 := trim(replace(c_rec.seq2, '-', ''));

                        insert into gom_master_metadata (
                            master_id,
                            master_revision,
                            dataelement_name,
                            dataelement_value,
                            seq1,
                            seq2,
                            score,
                            score_type,
                            confidence_score,
                            create_time
                        ) values ( l_master_id,
                                   l_revision,
                                   c_rec.dataelement_name,
                                   c_rec.dataelement_value,
                                   c_rec.seq1,
                                   c_rec.seq2,
                                   c_rec.score,
                                   c_rec.score_type,
                                   1,
                                   current_date );

                        halo_db_logger.write_log('Unstructured',
                                                 'HALO',
                                                 'GOM_GENERIC_AI_AUTOMATION_V3_BETA',
                                                 'GOM_GENERIC_AI_AUTOMATION_V3_BETA',
                                                 2,
                                                 'Inserted in GOM_MASTER_METADATA '
                                                 || 'dataelement_name '
                                                 || c_rec.dataelement_name
                                                 || ' dataelement_value '
                                                 || c_rec.dataelement_value
                                                 || 'seq1 '
                                                 || to_char(c_rec.seq1)
                                                 || 'seq2 '
                                                 || to_char(c_rec.seq2)
                                                 || 'score '
                                                 || to_char(c_rec.score)
                                                 || 'score_type '
                                                 || to_char(c_rec.score_type));

                    exception
                        when others then
                            halo_db_logger.write_log('Unstructured',
                                                     'HALO',
                                                     'GOM_GENERIC_AI_AUTOMATION_V3_BETA',
                                                     'GOM_GENERIC_AI_AUTOMATION_V3_BETA',
                                                     2,
                                                     'INSERT Error: '
                                                     || substr(sqlerrm, 1, 2000));

                            raise;
                    end;
                end loop;

                -- Update task notes and complete the workflow step
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Populated Metadata successfully',
                    p_pending_jobs => null
                );
                -- Mark the job as complete
                update gom_textract_queue
                set
                    completed = current_date
                where
                    jobid = l_jobid;

                gom_complete_wf_step_bot(p_instance_id);
            end if;
        else
            -- Log the failure and wait for the next check
            halo_db_logger.write_log('Unstructured', 'HALO', null, 'openai_get_response', 1,
                                     'AI job response failed with status: ' || apex_web_service.g_status_code);
        end if;

    end if;

exception
    when others then
        halo_db_logger.write_log('Unstructured', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V3_BETA', 4,
                                 'Failed to process the response for master id '
                                 || l_master_id
                                 || '. '
                                 || sqlerrm
                                 || ' (at ) '
                                 || dbms_utility.format_error_backtrace);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'The AI automation failed to process the case - please refer to the system error log for further details.'
            ,
            p_pending_jobs => null
        );

end;
/

