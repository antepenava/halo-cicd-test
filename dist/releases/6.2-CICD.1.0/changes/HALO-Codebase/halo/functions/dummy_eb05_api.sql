-- liquibase formatted sql
-- changeset HALO:1764243444688 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\dummy_eb05_api.sql
-- sqlcl_snapshot src/database/halo/functions/dummy_eb05_api.sql:null:eaaccb2b0a215a35a6eae13e938515d80b608228:create

create or replace function halo.dummy_eb05_api (
    l_master_id in number
) return clob is
    l_post_ext_url  varchar2(4000) := 'https://case-intake.insife.cloud:5100/api/calculate_eb05';
    l_request_body  clob;
    l_json_response clob;
begin
    -- Construct the JSON payload using a SQL query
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
        and data_slice_start >= (
            select
                min(data_slice_start)
            from
                mart_dataquery_dec_drug_frequencies
        )
        and data_slice_end <= (
            select
                max(data_slice_end)
            from
                mart_dataquery_dec_drug_frequencies
        );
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
    -- Store the modified API response in the gom_process_master table
    -- UPDATE gom_process_master
    -- SET MASTER_SNIPPETS = l_json_response
    -- WHERE MASTER_ID = l_master_id;
    return l_json_response;
exception
    when others then
        apex_debug.message('Error calling API: %s', sqlerrm);
        return 'Error: ' || sqlerrm;
end;
/

