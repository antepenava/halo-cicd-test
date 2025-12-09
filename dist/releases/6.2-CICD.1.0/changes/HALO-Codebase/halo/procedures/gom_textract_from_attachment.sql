-- liquibase formatted sql
-- changeset HALO:1764246528011 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_textract_from_attachment.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_textract_from_attachment.sql:null:a885f17a13c8383ac965239f920742ac897e8467:create

create or replace procedure halo.gom_textract_from_attachment (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Retrives the text from an attachment to the record where the automation runs - for multiple attachments, the total extracted text is concatenated.
--                     The textract result is stored in gom_attachment.related_narrative for use in downstream automations.

-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2023-04-19 Created (PSP) 
--                     2.0, 2024-05-06 Added retry for limit exceeded type errors (PSP) NVS-1261
------------------------------------------------  

    l_master_id          number := gom_get_instance_master_id(p_instance_id);
    l_revision           number := gom_current_prec_revision(l_master_id);
    l_binarydoc          blob;
    l_json_doc           clob;
    l_text               clob;
    l_line               varchar2(4000); -- Variable to hold each line of text
    l_pdftext            clob;
    l_error              clob;
    l_count              number := 0;
    l_master_description varchar2(4000);
    l_existingjobs       number := 0;
    l_completedjobs      number := 0;
    l_resp               clob;
    l_jobid              varchar2(2000);
    l_jobstatus          varchar2(2000);
    l_waitasyncproc      number := 0;
    l_maxfiles           number := 5; -- Hard limit on the number of files we accept per case.
    l_folder             varchar(500) := gom_get_common_profile_value('Textract', 'Folder');
    type cur_typ is ref cursor;
    c                    cur_typ;

    -- System switch controlling the max. number of chars to process (Avoiding extensive utilization bills if users upload large documents)
    l_maxcharstoproc     number := gom_get_common_profile_value('Comprehend', 'Max text size');

    -- Get attachments to process via Textract - hardcoded to the supported types (jpg, png, pdf and jpeg)
    cursor l_files is
    select
        object_store_ref_key
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and instr(object_store_ref_key, 'Original email') = 0   /* Original emails should not be processed as part of the textract service - the text in the mail is processed separately */
        and (
            -- Supported file types 
         instr(
            upper(object_store_ref_key),
            '.JPG'
        ) + instr(
            upper(object_store_ref_key),
            '.PNG'
        ) + instr(
            upper(object_store_ref_key),
            '.PDF'
        ) + instr(
            upper(object_store_ref_key),
            '.JPEG'
        ) > 0 );

begin 

    -- 1. Check if we are still waiting for non-sync. jobs to complete (from previous activations of this automation)          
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
    into l_completedjobs
    from
        gom_textract_queue
    where
            master_id = l_master_id
        and completed is not null;

--    SELECT FILENAME INTO original_file_name FROM GOM_ATTACHMENT WHERE MASTER_ID = l_master_id AND REVISION = l_revision and 
--    instr(OBJECT_STORE_REF_KEY, 'Original email') = 0   /* Original emails should not be processed as part of the textract service - the text in the mail is processed separately */
--        and (
--            instr(upper(OBJECT_STORE_REF_KEY), '.PDF')  > 0
--            ); 

    -- Only process this part the FIRST time (synchronous extraction of images and initiation of non-sync. PDF extraction) - otherwise go to non-sync. processing (PDFs)      
    if
        l_existingjobs = 0
        and l_completedjobs = 0
    then

        --------------------------------------
        -- Attachments keywords
        --------------------------------------
        for att in l_files loop
            dbms_lob.createtemporary(l_text, false);
            halo_db_logger.write_log('TEXTRACT', 'HALO', 'TEXTRACT_API', 'GOM_TEXTRACT_FROM_ATTACHMENT', 2,
                                     'attachment:' || att.object_store_ref_key);

            -- Start PDF processing (non-sync.)
            if instr(
                upper(att.object_store_ref_key),
                '.PDF'
            ) > 0 then
                begin    

--                    l_file_name := SUBSTR(att.filename, 1, INSTR(att.filename, '.', -1) - 1)
--                     || '_' || l_master_id
--                     || SUBSTR(att.filename, INSTR(att.filename, '.', -1));

--                    halo_db_logger.write_log('TEXTRACT', 'HALO', 'TEXTRACT_API', 'GOM_TEXTRACT_FROM_ATTACHMENT', 2,'attachment:' || att.OBJECT_STORE_REF_KEY);

--                    gom_write_log('INFO: GOM_TEXTRACT_FROM_ATTACHMENT - Initiating job for ' || l_master_id || ', attachment ' || att.OBJECT_STORE_REF_KEY);         
--                    l_resp := GOM_TEXTRACT_WS_ASYNC_START_AG(p_object => att.OBJECT_STORE_REF_KEY, p_bucket => null); /* Default bucket used */

                    l_resp := gom_textract_ws_async_start(
                        p_object    => gom_s3_presigned_url(att.object_store_ref_key),
                        p_file_name => att.object_store_ref_key,
                        p_folder    => l_folder,
                        p_master_id => l_master_id
                    ); /* Default bucket used */

                    -- Get response (jobID)                                        
                    begin
                        with json as (
                            select
                                l_resp
                            from
                                dual
                        )
                        select
                            jt."JobId"
                        into l_jobid
                        from
                            json so,
                            json_table ( so.l_resp, '$'
                                    columns (
                                        "JobId" path '$."JobId"'
                                    )
                                )
                            as jt;

                    end;

                    if l_jobid is not null then
                        insert into gom_textract_queue (
                            jobid,
                            created,
                            completed,
                            master_id,
                            ws_response,
                            object_store_ref_key
                        ) values ( l_jobid,
                                   current_date,
                                   null,
                                   l_master_id,
                                   l_resp,
                                   att.object_store_ref_key );

                        -- Flag that we now have a job pending and should wait for response
                        l_waitasyncproc := 1;
                    elsif instr(l_resp, 'Limit Exceeded') > 0 then  -- We hit limit. Wait and try again
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 0,
                            p_notes        => 'Retrying ('
                                       || l_resp
                                       || ')',
                            p_pending_jobs => 1
                        );

                        return;
                    else -- Hard error - stop and flag
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Unable to start asynchronous processing ('
                                       || l_resp
                                       || ' '
                                       || utl_http.get_detailed_sqlerrm
                                       || ')',
                            p_pending_jobs => 1
                        );

                        return;
                    end if;

                end;

            -- Not PDF. Process Images (Synchronous processing)
            else
--                l_json_doc := gom_textract_ws(att.object_store_ref_key);

                l_json_doc := gom_textract_ws(
                    p_object    => gom_s3_presigned_url(att.object_store_ref_key),
                    p_file_name => att.object_store_ref_key,
                    p_folder    => l_folder,
                    p_master_id => l_master_id
                );
            end if;

            if l_json_doc is not null then

                     -- Get extracted text
                      -- Open the cursor dynamically based on l_json_doc
                open c for 'SELECT JT."Text" textitem
                           FROM JSON_TABLE(:json_doc, ''$.Blocks[*]''
                             COLUMNS (
                                 "Text"  PATH ''$.Text'',
                                 "BlockType"  PATH ''$.BlockType'')
                           ) AS "JT" 
                           WHERE length(JT."Text") > 1 AND JT."BlockType" = ''LINE'''
                    using l_json_doc;

                -- Loop to fetch each line of text and append it to l_text
                loop
                    fetch c into l_line;  -- Fetch the text into l_line
                    exit when c%notfound;  -- Exit loop if no more rows

                    -- Ensure l_line is not NULL before appending
                    if l_line is not null then
                        -- Append the fetched text to l_text with a space
                        if dbms_lob.getlength(l_text) > 0 then
                            dbms_lob.writeappend(l_text, 1, ' ');
                        end if;

                        dbms_lob.writeappend(l_text,
                                             length(l_line),
                                             l_line);
                    end if;

                end loop;

                -- Close the cursor
                close c;
                update gom_attachment
                set
                    related_narrative = l_text,
                    doc_case_json = l_json_doc
                where
                        master_id = l_master_id
                    and revision = l_revision
                    and object_store_ref_key = att.object_store_ref_key;

            -- Add keywords 
            /*
            insert into 
            GOM_PROCESS_MASTER_X_KEYWORDS
            (MASTER_ID, KEYWORD, CONTEXT, CONTEXT_TIME, CONFIDENCE, CREATE_TIME, MODIFIED_TIME)

             select distinct l_master_id, jt.vText, jt.Category, current_timestamp, max(jt.Score), current_timestamp, current_timestamp
                    from (
                        json_table(l_json_doc FORMAT JSON, '$.Entities[*]'
                                columns (
                                    vText VARCHAR2(100) PATH '$.Text',
                                    Category VARCHAR2(100) PATH '$.Category',
                                    Score NUMBER PATH '$.Score'
                                )
                                ) as jt
                        ) group by l_master_id, jt.vText, jt.Category
                        ;
                */
            end if;

            -- Hard limit on the number of attachments to process.
            if l_count > l_maxfiles then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Extract keywords (auto): A maximum of '
                               || l_maxfiles
                               || ' files can be processed in each batch',
                    p_pending_jobs => 0
                );

                exit;
            end if;

        end loop;
    end if;

    -- Process pending (asynchronous) jobs (PDF documents)
    for att in (
        select
            jobid,
            object_store_ref_key,
            created
        from
            gom_textract_queue
        where
            completed is null
            and master_id = l_master_id
    ) loop
        if att.jobid is not null then            

            -- if the job is "dead" then flag and stop processing this case
            if att.created < current_date - 1 then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'No response from the Textract service. Please contact your system administrator.',
                    p_pending_jobs => null
                );

                return;
            end if;

             -- See if there is a result

            l_resp := gom_textract_ws_async_get(
                p_jobid     => att.jobid,
                p_file_name => att.object_store_ref_key,
                p_folder    => l_folder,
                p_master_id => l_master_id
            );

            with json as (
                select
                    l_resp
                from
                    dual
            )
            select
                jt."JobStatus"
            into l_jobstatus
            from
                json so,
                json_table ( so.l_resp, '$'
                        columns (
                            "JobStatus" path '$."JobStatus"'
                        )
                    )
                as jt;

            if
                l_jobstatus = 'SUCCEEDED'
                and att.jobid is not null
            then
                update gom_textract_queue
                set
                    ws_response = l_resp
                where
                    jobid = att.jobid;

                begin
                    dbms_lob.createtemporary(l_pdftext, false);  

                     -- Get extracted text
                    open c for 'WITH json AS (SELECT ws_response from GOM_TEXTRACT_QUEUE where jobid = :id)
                                       SELECT JT."Text" textitem
                                          FROM json SO,
                                          JSON_TABLE(SO.ws_response, ''$.Blocks[*]''
                                            COLUMNS (
                                                "Text"  PATH ''$.Text'',
                                                "BlockType"  PATH ''$.BlockType'')
                                            ) AS "JT" where length(JT."Text") > 1 and JT."BlockType" = ''LINE'''
                        using att.jobid;

                    loop
                        fetch c into l_json_doc;
                        exit when c%notfound;

                            -- Textract returns blocks - we append them one by one until reaching the end
                        dbms_lob.append(l_pdftext, ' ' || l_json_doc);
                    end loop;

                    close c;
                    update gom_textract_queue
                    set
                        ws_response = l_pdftext,
                        completed = current_date
                    where
                        jobid = att.jobid;

                    update gom_attachment
                    set
                        related_narrative = l_pdftext,
                        doc_case_json = l_resp
                    where
                            master_id = l_master_id
                        and revision = l_revision
                        and object_store_ref_key = att.object_store_ref_key;

                    l_count := l_count + 1;
                end;

            end if;

        end if;
    end loop;

    -- Complete - or flag record if errors occurred. If no errors occured and we are still awating async. processing then do nothing
    if
        l_error is null
        and l_waitasyncproc = 0
        and l_existingjobs = 0
    then
        gom_complete_wf_step_bot(p_instance_id);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Completed successfully',
            p_pending_jobs => 0
        );

    elsif l_error is not null then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Extract keywords (auto): ' || l_error,
            p_pending_jobs => 0
        );
    else
        update gom_wf_task_instance
        set
            wf_task_instance_notes = null
        where
            wf_task_instance_id = p_instance_id;

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Awaiting jobs to finalize. New jobs started: '
                       || l_waitasyncproc
                       || '. Existing, pending Jobs: '
                       || l_existingjobs,
            p_pending_jobs => 1
        );

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_TEXTRACT_FROM_ATTACHMENT - Error processesing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Processing of attachments (text extraction) failed. ' || sqlerrm,
            p_pending_jobs => null
        );

end;
/

