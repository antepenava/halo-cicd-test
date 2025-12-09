-- liquibase formatted sql
-- changeset HALO:1764243461214 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_format_json.sql
-- sqlcl_snapshot src/database/halo/functions/gom_format_json.sql:null:d51aa9ae8feb317ae5bb58b6f3ccff4e2ceb34da:create

create or replace function halo.gom_format_json (
    inputstring in clob
) return clob is 
------------------------------------------------ 
-- Purpose:            formats a text string to fulfil JSON formatting requirements (escaping special characters) 
-- Input/Output:       inputstring: text string to format, returns: formatted string 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    output clob;
begin 
  -- Replace invalid JSON characters with escape strings 
    output := replace(inputstring, '\', '\\');
    output := replace(output, '''', '');
    output := replace(output, '"', '\"');
    output := replace(output,
                      chr(10),
                      '\n');
    output := replace(output,
                      chr(13),
                      '\r');
    output := replace(output,
                      chr(9),
                      '\t');
    output := replace(output,
                      chr(8),
                      '\b');
    output := replace(output,
                      chr(8),
                      '\f');
    return output;
exception
    when others then
        return 'An unexpected error occured in GOM_FORMAT_JSON';
end;
/

