-- liquibase formatted sql
-- changeset HALO:1764246495095 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_literature_search_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_literature_search_call.sql:null:2cda3d6b215cffb158a72851c756d7da6d48e220:create

create or replace procedure halo.gom_literature_search_call (
    p_instance_id number
) is
   /*------------------------------------------------
   -- Purpose:          Calls the literature search endpoint and completes the workflow task if successfull
   -- Input/Output:     p_instance_id: The ID of the workflow task instance triggering the update
   -- Changes:            
                        1.1, 2025-02-18 (Amit Kumar) HLP-12475: Remove hardcoded values
   Owner                1.0, 2021-10-02 (PSP) 
   ------------------------------------------------*/
    v_master_id        number := gom_get_instance_master_id(p_instance_id);
    v_response         clob;
    l_revision         number := gom_current_prec_revision(v_master_id);
    v_status_code      varchar2(10);
    v_request          clob;
   --v_configID        VARCHAR2 (100) := gom_get_common_profile_value('Literature search', 'Configuration ID');
   --v_json_response   CLOB;
    v_payload          clob;
    l_job_count        number;
   -- Collections to hold extracted data
    l_job_created_date date;
    l_stop_interval    number := to_number ( gom_get_common_profile_value('Literature search', 'Search Stop Interval') );
    l_job_id           varchar2(4000);
    l_url              varchar(4000) := gom_get_common_profile_value('Literature search', 'URL');
    get_url            varchar(4000);

   -- Collections to hold extracted data
    type t_file_url is
        table of varchar2(4000);
    l_file_urls        t_file_url;
begin
    select
        count(jobid)
    into l_job_count
    from
        gom_textract_queue
    where
            master_id = v_master_id
        and object_store_ref_key = l_revision;

    if l_job_count = 0 then
        --   IF v_configID IS NULL THEN
        --      UPDATE gom_wf_task_instance
        --      SET    WF_FLAG_TASK_STEP = 1, WF_TASK_INSTANCE_NOTES = 'GOM_LITERATURE_SEARCH_CALL: Please make sure the Literature search > Configuration ID parameter is populated'
        --      WHERE  WF_TASK_INSTANCE_ID = p_instance_id;

        --      RETURN;
        --   END IF;

        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'x-api-key';
        apex_web_service.g_request_headers(1).value := gom_decrypt(gom_get_common_profile_value('Literature search', 'Authorization key'
        ));

      -- Create JSON request input (search parameters)
        begin
         -- Obs - currently only one selection is supported
            select
                json_object(
                    'db' value 'pubmed',                                                       --(select lower(lv_charval1) from gom_lv where lv_refid = 12 and lv_numval1 = CHILD_CHAR4000_1),
                            'searchTerm' value child_char4000_4,
                            'smartSearch' value decode(child_char255_1, 'Y', 'Y', 'N'),
                            'halo_id' value v_master_id
                )
            into v_request
            from
                gom_process_child
            where
                    child_id = v_master_id
                and child_current_revision = 1;

        exception
            when others then
                update gom_wf_task_instance
                set
                    wf_flag_task_step = 1,
                    wf_task_instance_notes = 'GOM_LITERATURE_SEARCH_CALL: failed to create search request'
                where
                    wf_task_instance_id = p_instance_id;

        end;

        gom_write_log('INFO: GOM_LITERATURE_SEARCH_CALL - REQUEST: ' || v_request);
        v_response := apex_web_service.make_rest_request(
            p_url         => l_url,
            p_body        => v_request,
            p_http_method => 'POST'
        );

        v_status_code := apex_web_service.g_status_code;
        if v_status_code = 202 then
         --response := gom_download_url_object_clob(p_object_url => l_doc_url)
            select
                job_id
            into l_job_id
            from
                json_table ( v_response, '$'
                    columns (
                        job_id varchar2 ( 4000 ) path '$.job_id'
                    )
                );

         -- Insert extracted job_id into gom_textract_queue
            insert into gom_textract_queue (
                jobid,
                created,
                completed,
                master_id,
                ws_response,
                object_store_ref_key
            ) values ( l_job_id,
                       systimestamp,
                       null,
                       v_master_id,
                       'SUCCESS',
                       to_char(l_revision) );

            update gom_wf_task_instance
            set
                wf_task_instance_notes = 'GOM_LITERATURE_SEARCH_CALL: Processed successfully.'
            where
                wf_task_instance_id = p_instance_id;

        else
            update gom_wf_task_instance
            set
                wf_flag_task_step = 1,
                wf_task_instance_notes = 'GOM_LITERATURE_SEARCH_CALL: Processing failed. Request: '
                                         || v_request
                                         || '. Status code '
                                         || v_status_code
                                         || '. Response '
                                         || v_response
            where
                wf_task_instance_id = p_instance_id;

            gom_write_log('ERROR: GOM_LITERATURE_SEARCH_CALL failed. Request: '
                          || v_request
                          || '. Response: '
                          || v_response || '.');
        end if;

        commit;                                                                                                                                                                  -- Commit the transaction
    end if;

    if l_job_count > 0 then
        --get call
        select
            jobid,
            created
        into
            l_job_id,
            l_job_created_date
        from
            gom_textract_queue
        where
                master_id = v_master_id
            and object_store_ref_key = l_revision;

        get_url := l_url
                   || '?job_id='
                   || l_job_id;
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'x-api-key';
        apex_web_service.g_request_headers(1).value := gom_decrypt(gom_get_common_profile_value('Literature search', 'Authorization key'
        ));

        v_response := apex_web_service.make_rest_request(
            p_url         => get_url,
            p_body        => v_request,
            p_http_method => 'GET'
        );

        v_status_code := apex_web_service.g_status_code;
        if v_status_code = 200 then
            --response := gom_download_url_object_clob(p_object_url => l_doc_url)
            select
                file_url
            bulk collect
            into l_file_urls
            from
                json_table ( v_response, '$[*]'
                    columns (
                        file_url varchar2 ( 4000 ) path '$.file'
                    )
                );

            -- Loop through extracted data
            for i in 1..l_file_urls.count loop
            -- Download and process file content
                begin
                    v_payload := gom_download_url_object_clob(p_object_url => l_file_urls(i));

               -- Insert into gom_lit_search_results table
                    insert into gom_lit_search_results (
                        id,
                        created,
                        master_id,
                        payload,
                        status,
                        entity_id
                    ) values ( gom_lit_search_results_seq.nextval,
                               systimestamp,
                               v_master_id,
                               v_payload,
                               'NEW',
                               sys_context('halo_ctx', 'HALO_ENTITY_ID') );

                    commit;
                exception
                    when others then
                        gom_write_log('ERROR: GOM_LITERATURE_SEARCH_CALL - Failed to process file for MASTER ID '
                                      || v_master_id
                                      || '. Error: ' || sqlerrm);
                end;
            end loop;

            gom_literature_search_get_results(p_instance_id);
            gom_complete_wf_step_bot(p_instance_id);
        else
            if l_job_created_date < sysdate - l_stop_interval then
                update gom_wf_task_instance
                set
                    wf_flag_task_step = 1,
                    wf_task_instance_notes = 'GOM_LITERATURE_SEARCH_CALL: Processing failed. Stop Literature Search due to date is older than '
                                             || l_stop_interval
                                             || ' day. Request: '
                                             || v_request
                                             || '. Status code '
                                             || v_status_code
                                             || '. Response '
                                             || v_response
                where
                    wf_task_instance_id = p_instance_id;

                gom_complete_wf_step_bot(p_instance_id);
            end if;
        end if;

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_LITERATURE_SEARCH_CALL failed - '
                      || v_master_id
                      || '. Request: '
                      || v_request
                      || '. ' || sqlerrm);
end;
/

