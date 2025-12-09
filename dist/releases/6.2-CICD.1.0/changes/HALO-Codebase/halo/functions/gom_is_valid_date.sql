-- liquibase formatted sql
-- changeset HALO:1764246096670 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_is_valid_date.sql
-- sqlcl_snapshot src/database/halo/functions/gom_is_valid_date.sql:null:3eb1312521849305467af5b96d2582bc11764ed0:create

create or replace function halo.gom_is_valid_date (
    input_date  in varchar2,
    char_length number default null
) return date
-- Purpose:            Used for validation rules, returns a date if its valid, returns null if there are any exeptions,
--                      it was initialy created to raise validation error for invalid months and days.
--                      This function can be used on validation rules with minimum precision on YY or YYMM or YYMMDD.
-- Input/Output:       p_input_date: output_date/null
-- Changes:            1.0, (HLP-8112 and HLP-8115) - 2024-02-28, Created (DH)
--                     1.1  2024/04/16 (DH) added switch for precision date, default is null
--                     1.2  2025/08/04 DH changed the regexp to only allow numeric values and (+-.)
 is
    output_date date;
begin
    if length(input_date) >= char_length
    or char_length is null then
        if regexp_like(input_date, '^[0-9.+-]+$') then
            select
                to_date(
                    case
                        when length(input_date) = 4  then
                            input_date || '0101'
                        when length(input_date) = 6  then
                            input_date || '01'
                        when length(input_date) < 4  then
                            null
                        when length(input_date) > 14 then
                            substr(input_date, 1, 14)
                        else
                            input_date
                    end,
                        'YYYYMMDDHH24MISS')
            into output_date
            from
                dual;

            return output_date;
        else
            return null;
        end if;

    else
        return null;
    end if;
exception
    when others then
        return null;
end;
/

