-- liquibase formatted sql
-- changeset HALO:1764324932651 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generic_ai_automation_v2.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generic_ai_automation_v2.sql:null:94cfe227955789580eaeb3f7e82bd27cb4961312:create

create or replace procedure halo.gom_generic_ai_automation_v2 (
    p_instance_id number
) is  
------------------------------------------------  
/*  Purpose:           Generic AI processing of cases
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update (this is automatically populated by HALO)  
-- Changes:            1.0, 2022-02-09 Created (PSP)  
--                     1.1, 2022-02-22 Updated to pull urls and API key from system config. Added master_id and revision default values.
--                     1.2, 2022-02-23 Added HALO post processing, PSP
--                     1.3, 2022-02-24 Added automatic deletion of stuck jobs (fails the task instance in HALO), PSP
--                     1.4, 2022-06-01 Updated to complete record in case of timeout
--                     1.5, 2022-07-24 PSP: Minor ed. update to add debug details. 
--                     1.6, 2024-08-02 PSP: Updated to build the narrative from the mail body - and then call AI to enhance the case.. 
--                     1.7 2024-02-20 PSP: Added subject to the narrative. 
*/
------------------------------------------------   
    -- Get master ID and revision from the workflow instance ID
    l_debug                   varchar2(500) := 'Initializing..';
    l_seq                     number;
    l_master_id               number := gom_get_instance_master_id(p_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);  
    -- Configurations
    l_startasynccallurl       varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Initiate URL');
    l_getasyncresponseurl     varchar2(1000) := gom_get_common_profile_value('AI Prediction Endpoint', 'Response URL');
    l_xapikey                 varchar2(100) := gom_decrypt(gom_get_common_profile_value('AI Prediction Endpoint', 'API Key'));
    l_payload                 clob;
    l_orgh1                   clob;
    l_error                   clob;
    l_count                   number := 0;
    l_timeout                 number := 0;
    l_existingjobs            number := 0;
    l_response                clob;
    l_jobid                   varchar2(2000);
    l_jobstatus               varchar2(2000);
    l_presignedurl            varchar2(2000);
    l_waitasyncproc           number := 0;
    l_clob                    clob;
    l_narrative               clob;
    l_mailbody                clob;
    l_mailsubject             varchar2(1000);
    l_existingnarrative       clob;
    l_icsrcontent             clob;
    l_presigned_url_list      clob;
    l_presigned_filename_list clob;
    l_unstructured_count      number;
    notes                     varchar2(4000);
    type cur_typ is ref cursor;
    c                         cur_typ;
begin
   
--    SELECT count(1) into l_count FROM gom_attachment WHERE master_id = l_master_id and revision = l_revision;
--    -- Check if no record in gom_attachment table then bot should be completed (AK-30/10/2024)
--    if l_count=0 then
--         GOM_COMPLETE_WF_STEP_BOT(p_instance_id);
--     end if;

    select
        wf_task_instance_notes
    into notes
    from
        gom_wf_task_instance
    where
        p_instance_id = wf_task_instance_id;

    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 1,
                             'WF_TASK_INSTANCE_NOTES' || notes); 
																												 
																														  

    -- For each iteration of the job (runs every 2nd minute) - Check if we are still waiting for non-sync. jobs to complete 
    select
        count(1)
    into l_existingjobs
    from
        gom_wf_task_instance
    where
            p_instance_id = wf_task_instance_id
        and wf_task_instance_notes is not null;

    -- Run in first iteration only
    if l_existingjobs = 0 then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Initiated processing..',
            p_pending_jobs => null
        );

        dbms_lob.createtemporary(l_narrative, false);

    -- This is checking unstructured form count for processing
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
            and doc_case_json is not null;
   
    -- select count(1) into l_unstructured_count
    -- from gom_process_master_linked_records where master_id = l_master_id and revision = l_revision; 
        l_debug := 'Get attachment(s)';
        begin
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
                    gom_complete_wf_step_bot(p_instance_id);
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => null,
                        p_notes        => 'No mail nody to process..',
                        p_pending_jobs => 0
                    );

            end;
               -- Get the mail body and remove html formatting
            if l_mailsubject is not null then
                l_debug := 'Append mail subject';
                dbms_lob.append(l_narrative,
                                regexp_replace(l_mailsubject, '<[^>]*>', ' '));
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Appended subject. Narrative size: '
                               || dbms_lob.getlength(l_narrative) / 1000
                               || 'kb',
                    p_pending_jobs => null
                );

            end if;

            l_debug := 'Get related narrative..';
            if l_unstructured_count > 0 then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Processing unstructured attachments',
                    p_pending_jobs => null
                );  

                -- Iterate through attachments that has a text extracted, and add them to the narrative clob
                for rec in (
                    select
                        related_narrative,
                        title
                    from
                        (
                            select
                                related_narrative,
                                title
                            from
                                gom_attachment
                            where
                                    master_id = l_master_id
                                and revision = l_revision
                                and lower(keywords) like '%unstructured%'
                                and related_narrative is not null -- Only attachments with text - make sure to run the Textract process first (seperate automation)
                            order by
                                dbms_lob.getlength(related_narrative) desc
                        )
                    where
                        rownum < 4 /* Max. 3 attachments processed */
                ) loop
                    dbms_lob.append(l_narrative,
                                    chr(10));
                    dbms_lob.append(l_narrative, ' -------- '
                                                 || rec.title
                                                 || ' --------- ');
                    dbms_lob.append(l_narrative, rec.related_narrative);
                end loop;

            end if;

            l_debug := 'Get mail body';  
        -- The email body contains the subject and signature, which are not useful in NLP. 
        -- Therefore, the email body is appended last in the narrative. 
        -- Amit is ignoring text after the subject text.
        -- Note: Amit will handle it later
            if l_mailbody is not null then
                l_debug := 'Append mail body';
                dbms_lob.append(l_narrative,
                                regexp_replace(l_mailbody, '<[^>]*>', ' '));
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Appended body. Narrative size: '
                               || dbms_lob.getlength(l_narrative) / 1000
                               || 'kb',
                    p_pending_jobs => null
                );

            end if;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'No attachments - just processing mail body',
                    p_pending_jobs => null
                );
        end;

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Narrative size before translation: '
                       || dbms_lob.getlength(l_narrative) / 1000
                       || 'kb',
            p_pending_jobs => null
        );

        l_clob := null;
        l_debug := 'Translate..';
        -- Translate 
        if l_narrative is not null then
            begin
                l_narrative := gom_translate_ws(l_narrative);
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 0,
                    p_notes        => 'Narrative-size after translation: '
                               || dbms_lob.getlength(l_narrative) / 1000
                               || 'kb',
                    p_pending_jobs => null
                );

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 0,
                        p_notes        => 'Translation not available - keeping original narrative',
                        p_pending_jobs => null
                    );
            end;
        end if;

        l_debug := 'Get count of narrative row..';
        begin
            select
                h_1
            into l_existingnarrative
            from
                     gom_process_master m
                join gom_e2br3_h h on h.master_id = m.master_id
                                      and h.revision = m.revision
            where
                    m.current_revision = 1
                and m.master_id = l_master_id;

        exception
            when no_data_found then
                l_existingnarrative := null;
        end;

        l_debug := 'Create ICSR..';

        -- Check below condition if no unstructured text the skip nlp API call (AK-30/10/2024)
        if
            ( l_existingnarrative is null
              or ( dbms_lob.getlength(l_existingnarrative) = 0 ) )
            and ( l_narrative is null
                  or ( dbms_lob.getlength(l_narrative) = 0 ) )
            and l_unstructured_count = 0
        then
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 1,
                                     'Unstructured text is empty so can not apply NLP for master id ' || l_master_id);

            gom_complete_wf_step_bot(p_instance_id);
        end if;

        if l_existingnarrative is null then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'Create ICSR. Narrative size: '
                           || dbms_lob.getlength(l_narrative) / 1000
                           || 'kb',
                p_pending_jobs => null
            );  

            -- Create ICSR data (we use the standard package to build the ICSR to ensure keys etc. are correctly populated)
            select
                json_object(
                    'CASE_ID' value l_master_id,
                            'CASE_NUM' value l_master_id,
                            'VERSION_NO' value 0,
                            'WF_ACTIVITY_ID' value null,
                            'C_1_1' value '',
                            'C_1_2' value null,
                            'C_1_3' value null,
                            'C_1_4' value to_char(current_date, 'YYYYMMDD'),
                            'C_1_5' value to_char(current_date, 'YYYYMMDD'),
                            'C_5_2' value null,
                            'C_5_3' value null,
                            'C_5_4' value null,
                            'REPORTER_INFO_C_2_R' value json_array(
                        json_object(
                            'CASE_ID' value l_master_id,
                            'SEQ_NUM' value 1
                        returning clob)
                    returning clob),
                            'PATIENT_D' value json_array(
                        json_object(
                            'CASE_ID' value l_master_id,
                            'D_2_1' value null
                        returning clob)
                    returning clob),
                            'NARRATIVES_H' value json_array(
                        json_object(
                            'CASE_ID' value l_master_id,
                            'H_1' value l_narrative /* Translated Mail body without HTML formatting */
                        returning clob)
                /* TO DO: Add original mail body to H_5 + language code */
                    returning clob)
                format json returning clob)
            into l_icsrcontent
            from
                dual;

            halo.icsr_import_xml.gom_e2br3_icsr_data_insert(
                p_json_text               => l_icsrcontent,
                p_master_id               => l_master_id,
                p_revision                => 1,
                p_dml_type                => 'UPDATE',
                p_new_master_id           => l_master_id,
                p_presigned_url_list      => l_presigned_url_list,
                p_presigned_filename_list => l_presigned_filename_list,
                p_wf_task_id              => null
            );

        else
            l_debug := 'Update existing ICSR..';
            dbms_lob.append(l_narrative, l_existingnarrative);
            update gom_e2br3_h
            set
                h_1 = l_narrative
            where
                    master_id = l_master_id
                and revision = l_revision;

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'Existing narrative updated, size after update: '
                           || dbms_lob.getlength(l_narrative) / 1000
                           || 'kb',
                p_pending_jobs => null
            );

        end if;

        -- End of basic ICSR creation - now go on to AI enhancement based on the narrative..
        -------------------------------------------------------------------------------------------------------
    end if;

    -- For each iteration of the job (runs every 2nd minute) - Check if we are still waiting for non-sync. jobs to complete 
    select
        count(1)
    into l_existingjobs
    from
        gom_textract_queue
    where
            master_id = l_master_id
        and completed is null;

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
        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 1,
                                 'Initiating call for case ' || l_master_id);
    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Please make sure that all configurations (URLs and API keys) are setup for the Prediction AI engine',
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

    elsif l_existingjobs = 0 then
        l_debug := 'Run new job logic..';
        -- Get the payload we want to send to the AI service
        dbms_lob.createtemporary(l_payload, false);
        l_debug := 'Build ICSR R3 Json data..';

       -- TEMP - FOR DEMO ---- PSP 01-10-2024
  /*     begin

           select h_1 into l_orgH1 from gom_e2br3_h where  MASTER_ID = L_MASTER_ID AND REVISION = L_REVISION; 

           UPDATE GOM_E2BR3_H SET H_1 = 
           dbms_lob.substr(h_1, DBMS_LOB.INSTR(h_1, 'Br.', 1)-DBMS_LOB.INSTR(h_1, 'Hi', 1), DBMS_LOB.INSTR(h_1, 'Hi', 1))
           WHERE MASTER_ID = L_MASTER_ID AND REVISION = L_REVISION; 
       
       exception when others then null;
       end; 
*/
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Pass case to NLP..',
            p_pending_jobs => null
        );

        l_payload := icsr_export_json.get_icsr(
            p_master_id => l_master_id,
            p_revision  => l_revision,
            p_flavor    => 0
        ); 
       

--       UPDATE GOM_E2BR3_H SET H_1 = 
--           l_orgH1 WHERE MASTER_ID = L_MASTER_ID AND REVISION = L_REVISION; 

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
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 4,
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
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 1,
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
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 4,
                                     'Call to AI service (get response) '
                                     || l_getasyncresponseurl
                                     || ' failed with response '
                                     || l_response
                                     || ' - '
                                     || apex_web_service.g_status_code); 
        -- Process response
        else
            l_debug := 'Process response..';
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 1,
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
                    ) values ( nvl(c_rec.master_id, l_master_id),  -- Use the current record id if nothing is provided by the API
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
                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 4,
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
                p_flag         => 1,
                p_notes        => 'The AI engine is not responding currently - please re-run the step once the AI engine is again available'
                ,
                p_pending_jobs => null
            );
        end if;

    end if;

exception
    when others then
        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V2', 4,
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
            p_flag         => 1,
            p_notes        => 'The AI automation failed to process the case - please refer to the system error log for further details.'
            ,
            p_pending_jobs => null
        );

end;
/

