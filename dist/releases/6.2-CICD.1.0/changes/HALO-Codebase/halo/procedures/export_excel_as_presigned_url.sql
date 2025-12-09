-- liquibase formatted sql
-- changeset HALO:1764246454864 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\export_excel_as_presigned_url.sql
-- sqlcl_snapshot src/database/halo/procedures/export_excel_as_presigned_url.sql:null:bc025ebb646db2220c0d7e58d80c43303a7e29c6:create

create or replace procedure halo.export_excel_as_presigned_url (
    p_region_id in number,
    p_page_id   in number,
    p_url       out varchar2
) is

    l_file_name varchar2(255) := 'HALOReportExport'
                                 || gom_reportexport.nextval
                                 || '.json';
    l_json      clob;
    l_page_id   number;
    l_region_id number;
    l_response  clob;
    l_url       varchar(255) := gom_get_common_profile_value('EXCEL Generator', 'URL');
    j           apex_json.t_values; 
------------------------------------------------ 
-- Purpose:            Exports a HALO doc Excel
-- Input/Output:       
-- Version:            1.0, 2021-03-31
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
begin
    l_json := gom_export_to_excel_json(p_region_id, p_page_id);
    l_file_name := l_file_name;
    l_response := apex_web_service.make_rest_request(
        p_url         => l_url,
        p_http_method => 'POST',
        p_body        => l_json
    );

    apex_json.parse(j, l_response);
--  p_url := l_json || ' - ' || l_response;
    p_url := apex_json.get_varchar2(
        p_path   => 'xlsxfile',
        p0       => 1,
        p_values => j
    );
--  p_url := l_json;
--  p_url := l_response;
--  select trim(both '"' from p_url) into p_url from dual;
 --  apex_json.parse(j, '{"statusCode": 200, "body": [{ "xlsxfile": "https://www.google.com" } ] }'); 
 --  dbms_output.put_line(apex_json.get_varchar2(p_path=>'body[%d].xlsxfile',p0=> 1,p_values=>j)); 
end;
/

