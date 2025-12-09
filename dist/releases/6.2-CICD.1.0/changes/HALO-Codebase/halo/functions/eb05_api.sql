-- liquibase formatted sql
-- changeset HALO:1764324106885 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\eb05_api.sql
-- sqlcl_snapshot src/database/halo/functions/eb05_api.sql:null:60d0158b3776b9794eb66170123ae4fd5c4fe796:create

create or replace function halo.eb05_api (
    l_master_id in number
) return clob is

    l_post_ext_url   varchar2(4000) := 'https://case-intake.insife.cloud:5100/api/calculate_eb05';
    l_request_body   clob;
    l_json_response  clob;
    l_final_response clob := '';
    l_row_count      integer;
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

begin
    for slice_rec in slice_cursor loop
        -- Construct the JSON payload for each slice
        select
            json_arrayagg(
                json_object(
                    'AE' value event_pt,
                    'count' value dec_count,
                    'name' value product_name
                )
            returning clob)
        into l_request_body
        from
            mart_dataquery_dec_drug_frequencies
        where
                run_master_id = l_master_id
            and event_pt is not null
            and product_name is not null
            and data_slice_start = slice_rec.data_slice_start
            and data_slice_end = slice_rec.data_slice_end;
        -- Make the web service request using POST method
        apex_web_service.g_request_headers.delete;
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        l_json_response := apex_web_service.make_rest_request(
            p_url         => l_post_ext_url,
            p_http_method => 'POST',
            p_body        => l_request_body
        );

        l_json_response := replace(l_json_response, '"', '');
        
        -- Store the modified API response and slice dates in the GOM_TEXTRACT_QUEUE table
        --   INSERT INTO DUMMY_GOM_TEXTRACT_QUEUE (JOBID, CREATED, COMPLETED, MASTER_ID, WS_RESPONSE,	OBJECT_STORE_REF_KEY, ENTITY_ID)
        --   VALUES (l_json_response, slice_rec.DATA_SLICE_START, slice_rec.DATA_SLICE_END, 112148,'SUCCESS','SIGNAL', 6);
        -- Check if a row already exists with the same CREATED, COMPLETED, and MASTER_ID
        select
            count(*)
        into l_row_count
        from
            gom_textract_queue
        where
                created = slice_rec.data_slice_start
            and completed = slice_rec.data_slice_end
            and master_id = l_master_id;
        -- Insert only if no such row exists
        if l_row_count = 0 then
            insert into gom_textract_queue (
                jobid,
                created,
                completed,
                master_id,
                ws_response,
                object_store_ref_key,
                entity_id
            ) values ( l_json_response,
                       slice_rec.data_slice_start,
                       slice_rec.data_slice_end,
                       l_master_id,
                       'PROCESSING',
                       'SIGNAL',
                       2 );

        else
            update gom_textract_queue
            set
                ws_response = 'PROCESSING'
            where
                    created = slice_rec.data_slice_start
                and completed = slice_rec.data_slice_end
                and master_id = l_master_id;

        end if;
        -- UPDATE DUMMY_GOM_TEXTRACT_QUEUE
        -- SET JOBID = l_json_response,
        --     OBJECT_STORE_REF_KEY = 'SIGNAL',
        --     ENTITY_ID = 6,
        --     WS_RESPONSE  = 'SUCCESS'
        -- WHERE MASTER_ID = 112148
        --   AND CREATED = slice_rec.DATA_SLICE_START
        --   AND COMPLETED = slice_rec.DATA_SLICE_END;
        -- Append the current response to the final response
        l_final_response := l_final_response
                            || l_json_response
                            || ',';
        commit;
    end loop;
    -- Remove the trailing comma from the final response
    l_final_response := rtrim(l_final_response, ',');
    return l_final_response;
exception
    when others then
        apex_debug.message('Error calling API: %s', sqlerrm);
        return 'Error: ' || sqlerrm;
end;
/

