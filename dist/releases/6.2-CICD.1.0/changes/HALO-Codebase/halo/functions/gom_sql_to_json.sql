-- liquibase formatted sql
-- changeset HALO:1764324609533 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_sql_to_json.sql
-- sqlcl_snapshot src/database/halo/functions/gom_sql_to_json.sql:null:f2fe5600c1db55257ed6d849046b0ea13da83fe6:create

create or replace function halo.gom_sql_to_json (
    sqltext clob
) return clob is 
    ------------------------------------------------ 
    -- Purpose:            Convert an SQL statement into docxtemplater JSON format. 
    -- Input/Output: 
    --                     slqtext: Statement to convert into json 
    -- Version:            2.0 
    -- Changes:            1.0, 2018-02-03 (PSP) Created 
    --                     2.0 2019-06-20 (PSP) Loop corrected to ensure that it does not run twice 
    --                     3.0 2024-05-17 (CA) HLP-8787  Replaced trim function to remove trailing ',' halo_clob_util.trim_clob

    ------------------------------------------------ 
    type curtyp is ref cursor;
    jsontext   clob;
    jsonrow    clob;
    v_cursor   curtyp;
    l_clob_len number;
    l_split    number := 0;
begin
    dbms_lob.createtemporary(jsonrow, false);
    dbms_lob.createtemporary(jsontext, false);
    if lower(sqltext) like 'select %' then
        open v_cursor for sqltext;

        loop
            fetch v_cursor into jsonrow;
            exit when v_cursor%notfound;
            jsontext := jsontext
                        || jsonrow
                        || ','; --REPLACE(REPLACE(jsonrow, '<', '&lt;'), '>', '&gt;') ; 
        end loop;

        close v_cursor; 
        
      --jsontext := halo_clob_util.trim_clob('TRAILING', ',', jsontext); Broken HLP-10144
        jsontext := trim(trailing ',' from jsontext);
    -- GOM_WRITE_LOG('INFO: GOM_SQL_TO_JSON: string length(l_split) :' || l_split || ',  ' || l_clob_len );  -- CA debugging help
    else
        halo_db_logger.write_log('Core',
                                 'HALO',
                                 null,
                                 'GOM_SQL_TO_JSON',
                                 4,
                                 'GOM_SQL_TO_JSON: Invalid sql select statement: ' || lower(sqltext));

        return null;
    end if;

    return jsontext;
end;
/

