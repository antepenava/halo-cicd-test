-- liquibase formatted sql
-- changeset HALO:1764324107099 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\eb05_get_api.sql
-- sqlcl_snapshot src/database/halo/functions/eb05_get_api.sql:null:7d0a17295342f9188615b8f1763649d2438144b5:create

create or replace function halo.eb05_get_api (
    l_master_id in number
) return clob is

    l_get_ext_url    varchar2(4000) := 'https://case-intake.insife.cloud:5100/api/calculate_eb05/';
    l_json_response  clob;
    l_final_response clob := '';
    l_row_count      integer;
    l_jobid          varchar2(4000);
    l_eb05_value     varchar2(4000);
    l_created        date;
    l_completed      date;
    
    -- Cursor to fetch JOBIDs from GOM_TEXTRACT_QUEUE table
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

    jobid_rec        jobid_cursor%rowtype;
    type t_eb05 is
        table of varchar2(4000);
    l_eb05_values    t_eb05;
    type t_products is
        table of varchar2(4000);
    l_products       t_products;
    type t_events is
        table of varchar2(4000);
    l_events         t_events;
begin
    open jobid_cursor;
    loop
        fetch jobid_cursor into jobid_rec;
        exit when jobid_cursor%notfound;
        l_jobid := jobid_rec.jobid;
        l_created := jobid_rec.created;
        l_completed := jobid_rec.completed;
        
        -- Make the web service request using GET method
        apex_web_service.g_request_headers.delete;
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        l_json_response := apex_web_service.make_rest_request(
            p_url         => l_get_ext_url || l_jobid,
            p_http_method => 'GET'
        );
        
        -- Extract the required fields from the JSON response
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
            json_table ( l_json_response, '$.result[*]'
                columns (
                    eb05 varchar2 ( 4000 ) path '$.EB05',
                    product varchar2 ( 4000 ) path '$.Product',
                    event varchar2 ( 4000 ) path '$."Adverse Event"'
                )
            );
        -- Append each EB05 value to the final response
        for i in 1..l_eb05_values.count loop
            l_final_response := l_final_response
                                || l_eb05_values(i)
                                || ',';
            
            -- Update the MART_DATAQUERY_DEC_DRUG_FREQUENCIES table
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
            object_store_ref_key = 'SIGNAL',
            entity_id = 5
        where
                jobid = l_jobid
            and master_id = l_master_id;

        commit;
    end loop;

    close jobid_cursor;
    
    -- Remove the trailing comma from the final response
    l_final_response := rtrim(l_final_response, ',');
    return l_final_response;
exception
    when others then
        apex_debug.message('Error calling API: %s', sqlerrm);
        return 'Error: ' || sqlerrm;
end;
/

