-- liquibase formatted sql
-- changeset HALO:1764324106453 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\data_load_decode_value.sql
-- sqlcl_snapshot src/database/halo/functions/data_load_decode_value.sql:null:32ab75569c87578e9b2030ed72ba36fa65d641dd:create

create or replace function halo.data_load_decode_value (
    p_text_value in varchar2,
    p_lov_sql    in varchar2
) return varchar2 is
------------------------------------------------
-- Purpose:            Retrieves the ID from a lov when provided with the value and the LOV SQL. Limited to 5000 values in the code list
-- Input/Output:       p_text_value: Textual value
--                     p_lov_sql: SQL of List of value 
-- Version:            1.0
-- Changes:            2020-02-01 PSP, Created  [HALO Patch 2.1.1 / CSSERVICE-21896]
--                     2020-02-05 PSP, Exception handling for p_lov_sql value being added to return error details to caller (HALO 2.2). LovRec definition updated to be able to handle varchar IDs       
------------------------------------------------ 
    l_decode_value       number := null;
    l_decode_value_found boolean := false;
begin
      
   -- Get the "reversed" decode value from the lookup and ignore case
    if
        p_lov_sql is not null
        and instr(
            lower(p_lov_sql),
            'select'
        ) = 1
    then
        begin
            l_decode_value := apex_item.text_from_lov_query(
                upper(p_text_value),
                'select b, upper(a) from ('
                || p_lov_sql
                || ')',
                null
            );

        exception
            when others then
                l_decode_value := null; -- If we cannot decode the code list value then return blank (Data loader do not handle misalignements in code lists)
        end;
    else
        l_decode_value := replace(p_text_value, '''', ''''''); -- No LOV provided - just return the input value
    end if;

    return l_decode_value;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'DATA_LOAD_DECODE_VALUE', 4,
                                 'ERROR - DATA_LOAD_DECODE_VALUE: '
                                 || p_text_value
                                 || '. SQL: '
                                 || p_lov_sql
                                 || '. '
                                 || sqlerrm);

        return null;
end;
/

