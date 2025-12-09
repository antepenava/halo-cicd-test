-- liquibase formatted sql
-- changeset HALODB:1764246568086 stripComments:false  logicalFilePath:HALO-Codebase\halodb\functions\gom_is_valid_date.sql
-- sqlcl_snapshot src/database/halodb/functions/gom_is_valid_date.sql:null:18e316ab9d049d139dc9b704dec428e10e016683:create

create or replace function halodb.gom_is_valid_date (
    input_date in varchar2
) return date
-- Purpose:            Used for validation rules, returns a date if its valid, returns null if there are any exeptions,
--                      it was initialy created to raise validation error for invalid months and days.
--                      This function can be used on validation rules with minimum precision on YY or YYMM or YYMMDD.
-- Input/Output:       p_input_date: output_date/null
-- Changes:            1.0, (HLP-8112 and HLP-8115) - 2024-02-28, Created (DH)
 is
    output_date date;
begin
    select
        to_date(
            case
                when length(regexp_replace(input_date, '[^0-9]', '')) = 8 then
                    regexp_replace(input_date, '[^0-9]', '')
                    || '1230'
                when length(regexp_replace(input_date, '[^0-9]', '')) = 4 then
                    regexp_replace(input_date, '[^0-9]', '')
                    || '1230'
                when length(regexp_substr(input_date, '^[0-9]*$')) = 6    then
                    regexp_substr(input_date, '^[0-9]*$')
                    || '28' -- if its 30 then this function would not work for February
                when length(regexp_replace(input_date, '[^0-9]', '')) < 4 then
                    null
                else
                    regexp_replace(input_date, '[^0-9]', '')
            end,
                'YYYYMMDDHH24MISS')
    into output_date
    from
        dual;

    return output_date;
exception
    when others then
        return null;
end;
/

