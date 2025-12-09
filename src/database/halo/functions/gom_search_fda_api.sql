create or replace function halo.gom_search_fda_api (
    limit in varchar2 default '1'
) return clob is 
------------------------------------------------ 
-- Purpose:            POC function to search the FDA AE API (currently not used) 
-- Input/Output:       limit: no of records returned 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    l_clob   clob;
    l_buffer varchar2(32767);
    l_amount number;
    l_offset number;
    j        apex_json.t_values;
    l_paths  apex_t_varchar2;
    l_output clob;
begin
    l_clob := apex_web_service.make_rest_request(
        p_url         => 'https://api.fda.gov/drug/event.json',
        p_http_method => 'GET',
        p_parm_name   => apex_util.string_to_table('limit'),
        p_parm_value  => apex_util.string_to_table(limit)
    ); 
    -- cleanup 
    delete from openfda_json; 
    -- add result in temp table 
    insert into openfda_json ( result ) values ( l_clob ); 
    -- JSON processing goes here... 
    /* 
    apex_json.parse(j, l_clob); 
    l_paths := apex_json.find_paths_like ( 
        p_values         => j, 
        p_return_path => 'results[%]'); 
    for i in 1 .. l_paths.count loop 
        l_output := l_output || 'Companynumb: ' || apex_json.get_varchar2(p_values => j, p_path => l_paths(i)||'.companynumb') || ', ' ;  
    end loop;*/
    return l_clob;
end;
/


-- sqlcl_snapshot {"hash":"0ca5b398d8bbfe32f120e679580685bb89cecd7f","type":"FUNCTION","name":"GOM_SEARCH_FDA_API","schemaName":"HALO","sxml":""}