-- liquibase formatted sql
-- changeset HALO:1764243468189 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_distinct_values.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_distinct_values.sql:null:db1141a524e6a427de146352ec8c52e274df469d:create

create or replace function halo.gom_get_distinct_values (
    p_string    in varchar2 default null,
    p_delimiter in varchar2 default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            This function removes duplicate values from a string and returns the unique occurences 
-- Input/Output:       p_string: String with delimited values where duplicate entries exist, p_delimiter: Delimiter between values 
-- Changes:            1.0, 2019-10-27 (PSP) Created 
------------------------------------------------  
    l_result varchar2(4000);
begin
    begin
        select
            listagg(column_value, p_delimiter) within group(
            order by
                1
            )
        into l_result
        from
            (
                select distinct
                    column_value
                from
                    apex_string.split(p_string, p_delimiter)
            )
        group by
            1;

    exception
        when others then
            null;
    end;

    return l_result;
end;
/

