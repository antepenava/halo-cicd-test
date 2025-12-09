-- liquibase formatted sql
-- changeset HALO:1764324909855 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\eb05_stats.sql
-- sqlcl_snapshot src/database/halo/procedures/eb05_stats.sql:null:d853783a7a86127c9e7355d66ce43da9b53a299f:create

create or replace procedure halo.eb05_stats (
    p_wf_task_instance_id in number
) is
------------------------------------------------ 
-- Purpose:            Automates the EB05 workflow to calculate EB05 statistics for signal detection.
--                     It checks for the presence of EB05 job entries in the GOM_TEXTRACT_QUEUE table,
--                     processes the data if necessary, and updates the workflow status.
-- Input/Output:       P_WF_TASK_INSTANCE_ID: Workflow task instance ID.
-- Changes:            1.0, 2024-07-31 Initial version created (Muskan Gupta)
------------------------------------------------ 
    l_master_id       number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision        number := gom_current_prec_revision(l_master_id);
    l_count           integer;
    l_success_count   integer;
    l_response        clob;
    l_request_body    clob;
    l_current_data    clob;
    l_background_data clob;
    l_job_id          varchar2(500);
    l_status          varchar2(50);
    l_created         date;
    l_completed       date;
    type t_eb05 is
        table of varchar2(4000);
    l_eb05_values     t_eb05;
    type t_products is
        table of varchar2(4000);
    l_products        t_products;
    type t_events is
        table of varchar2(4000);
    l_events          t_events;
    cursor slice_cursor is
    select
        data_slice_start,
        data_slice_end
    from
        mart_dataquery_dec_drug_frequencies
    where
            run_master_id = l_master_id
        and event_pt is not null
        and product_name is not null
    group by
        data_slice_start,
        data_slice_end
    order by
        data_slice_start;

    freq_record       slice_cursor%rowtype;
    no_records        boolean := false;
    -- FOR GET CALL
    cursor jobid_cursor is
    select
        jobid,
        created,
        completed
    from
        gom_textract_queue
    where
            master_id = l_master_id
        and ws_response like '%PROCESSING%';

    jobid_rec         jobid_cursor%rowtype;
begin
    halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                             'master '
                             || l_master_id
                             || 'revision '
                             || l_revision);

    select
        count(jobid)
    into l_success_count
    from
        gom_textract_queue
    where
            master_id = l_master_id
        and upper(ws_response) like '%SUCCESS%';

    halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                             'SUCCESS COUNT ' || l_success_count);
    -- Check if l_master_id is present in GOM_TEXTRACT_QUEUE table
    select
        count(*)
    into l_count
    from
        gom_textract_queue
    where
        master_id = l_master_id;

    halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                             'TOTAL COUNT ' || l_count);
    -- if both count are equal means all job is processed
    if
        l_count > 0
        and l_success_count = l_count
    then
        -- BOT COMMIT
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => null,
            p_notes        => 'EB05 Calculations are completed.',
            p_pending_jobs => 0
        );

        gom_complete_wf_step_bot(p_wf_task_instance_id);
    end if;
    -- IF NO RECORD FOUND THEN COMPLETE WF
    begin
        open slice_cursor;
        fetch slice_cursor into freq_record;
        if slice_cursor%notfound then
            no_records := true;
        end if;
        close slice_cursor;
        if no_records = true then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => null,
                p_notes        => 'No data for EB05 Calculations - skipping..',
                p_pending_jobs => 0
            );

            gom_complete_wf_step_bot(p_wf_task_instance_id);
        end if;

    end;
        --GOM_UPDATE_TASK_NOTES (p_instance_id => P_WF_TASK_INSTANCE_ID, p_flag => null, p_notes => 'Start EB05 Calculation', p_pending_jobs => 0);   
        
        -- Call appropriate function based on presence of l_master_id
    if l_count = 0 then
        begin
            halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                                     'START cursor');
            for slice_rec in slice_cursor loop
                    -- Construct the JSON payload for each slice
                    -- SELECT JSON_ARRAYAGG(
                    --         JSON_OBJECT(
                    --             'AE'    VALUE EVENT_PT,
                    --             'count' VALUE DEC_COUNT,
                    --             'name'  VALUE PRODUCT_NAME
                    --         )
                    --         RETURNING CLOB
                    --     )
                    --     INTO l_current_data
                    --     FROM MART_DATAQUERY_DEC_DRUG_FREQUENCIES
                    --     WHERE RUN_MASTER_ID =l_master_id
                    --     AND RUN_REVISION = l_revision -- INCLUDE REVISION
                    --     AND EVENT_PT IS NOT NULL
                    --     AND PRODUCT_NAME IS NOT NULL 
                    --     AND DATA_SLICE_START = slice_rec.DATA_SLICE_START
                    --     AND DATA_SLICE_END = slice_rec.DATA_SLICE_END;
                    -- for background data
                select
                    json_arrayagg(
                        json_object(
                            'AE' value event_pt,
                                    'count' value count(*),
                                    'name' value product_name_as_coded
                        )
                    returning clob)
                into l_request_body
                from
                    mart_dataquery_dec_ll
                where
                    ( run_master_id in (
                        with c as (
                            select
                                child_char255_34 as val
                            from
                                gom_process_child
                            where
                                    child_id = l_master_id
                                and child_revision = l_revision
                        )
                        select
                            regexp_substr(c.val, '[^:]+', 1, level) as bg_master_id
                        from
                            dual, c
                        connect by
                            regexp_substr(c.val, '[^:]+', 1, level) is not null
                    )
                      or ( run_master_id = l_master_id
                           and run_revision = l_revision ) )
                    and event_pt is not null
                    and product_name_as_coded is not null
                    and to_date(case_latest_receipt_date, 'DD-MM-YYYY') >= to_date(slice_rec.data_slice_start, 'DD-MM-YY')
                    and to_date(case_latest_receipt_date, 'DD-MM-YYYY') <= to_date(slice_rec.data_slice_end, 'DD-MM-YY')
                group by
                    event_pt,
                    product_name_as_coded;
                    -- merge json objects
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => null,
                    p_notes        => 'Post request for EB05 initiated and Wait for EB05 Response' || ' (first run)',
                    p_pending_jobs => 0
                ); 
                    --l_response := EB05_API(l_master_id);
                l_response := eb05_api_call(
                    p_method       => 'POST',
                    p_request_body => l_request_body
                );
                l_response := replace(l_response, '"', '');
                l_response := replace(
                    replace(l_response,
                            chr(13),
                            ''),
                    chr(10),
                    ''
                );

                insert into gom_textract_queue (
                    jobid,
                    created,
                    completed,
                    master_id,
                    ws_response,
                    object_store_ref_key
                ) values ( l_response,
                           slice_rec.data_slice_start,
                           slice_rec.data_slice_end,
                           l_master_id,
                           'PROCESSING',
                           'SIGNAL' );

                commit;
                    --DBMS_OUTPUT.PUT_LINE('EB05_API called, response: ' || l_response);
            end loop;

        end;

        return;
    end if;
    -- for Async call
    if l_count > 0 then
        -- l_master_id is present, call EB05_GET_API
        --GOM_UPDATE_TASK_NOTES (p_instance_id => P_WF_TASK_INSTANCE_ID, p_flag => null, p_notes => 'Waiting for EB05 Response:', p_pending_jobs => 0); 
        halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                                 'GET EB05 stats ' || l_count);

        open jobid_cursor;
        loop
            fetch jobid_cursor into jobid_rec;
            exit when jobid_cursor%notfound;
            l_job_id := jobid_rec.jobid;
            l_created := jobid_rec.created;
            l_completed := jobid_rec.completed;
            l_response := eb05_api_call(p_job_id => l_job_id);
                 -- Check the status key in the JSON response
            select
                status
            into l_status
            from
                json_table ( l_response, '$'
                    columns (
                        status varchar2 ( 50 ) path '$.status'
                    )
                );
                --dbms_output.put_line(l_status);
            halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 1,
                                     'current EB05 status ' || l_status);

            if lower(l_status) = 'success' then
                select
                    eb05,
                    product,
                    event
                bulk collect
                into
                    l_eb05_values,
                    l_products,
                    l_events
                from
                    json_table ( l_response, '$.result[*]'
                        columns (
                            eb05 number path '$.EB05',
                            product varchar2 ( 4000 ) path '$.Product',
                            event varchar2 ( 4000 ) path '$."Adverse Event"'
                        )
                    );
                     -- Update the MART_DATAQUERY_DEC_DRUG_FREQUENCIES table
                halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'update MART_DATAQUERY_DEC_DRUG_FREQUENCIES table', 1,
                                         'start');
                for i in 1..l_eb05_values.count loop
                    update mart_dataquery_dec_drug_frequencies
                    set
                        eb05 = l_eb05_values(i)
                    where
                            product_name = l_products(i)
                        and event_pt = l_events(i)
                        and run_master_id = l_master_id
                        and data_slice_start = l_created
                        and data_slice_end = l_completed;

                end loop;
                    -- Update the GOM_TEXTRACT_QUEUE table with the new response
                update gom_textract_queue
                set
                    ws_response = 'SUCCESS',
                    object_store_ref_key = 'SIGNAL'
                where
                        jobid = l_job_id
                    and master_id = l_master_id;

                commit;
                halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'updated GOM_TEXTRACT_QUEUE job status', 1,
                                         'Done');
                if l_count = 1 then
                        -- BOT COMMIT
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => null,
                        p_notes        => 'EB05 Calculations are completed.',
                        p_pending_jobs => 0
                    );

                    gom_complete_wf_step_bot(p_wf_task_instance_id);
                end if;

            elsif lower(l_status) = 'error' then
                halo_db_logger.write_log('SIGNAL', 'HALO', 'EB05_STATS', 'EB05_STATS', 4,
                                         'Error in EB05 status for job ID: ' || l_job_id);

                gom_complete_wf_step_bot(p_wf_task_instance_id);
            end if;

        end loop;

        close jobid_cursor;
        --DBMS_OUTPUT.PUT_LINE('EB05_GET_API called, response: ' || l_response);
        return;
    end if;

exception
    when others then
        -- Handle exceptions as needed
        halo_db_logger.write_log('SIGNAL',
                                 'HALO',
                                 'EB05_STATS',
                                 'EB05_STATS',
                                 4,
                                 'ERROR EB05_STATS CALCULATION RECORD. Master Id:'
                                 || l_master_id
                                 || chr(10)
                                 || '. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        dbms_output.put_line('Error: ' || sqlerrm);
end;
/

