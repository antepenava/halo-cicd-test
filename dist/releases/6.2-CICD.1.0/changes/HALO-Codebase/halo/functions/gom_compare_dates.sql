-- liquibase formatted sql
-- changeset HALO:1764243455077 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_compare_dates.sql
-- sqlcl_snapshot src/database/halo/functions/gom_compare_dates.sql:null:3f9ed0cfb8b8fe6c025aef46bceb1be044fd1a7d:create

create or replace function halo.gom_compare_dates (
    start_date in varchar2,
    end_date   in varchar2
) return number is

-- Purpose:            Used for validation rules, checks which date is greater
--                     or if its in the future and decodes the partial dates
-- Input/Output:       START_DATE/END_DATE : return 1 or 0
-- Changes:            1.0, 2024-05-23, Created (VK)

    v_start varchar2(20 char);
    v_end   varchar2(20 char);
    startd  timestamp;
    endd    timestamp;
    delta   number;
begin
    select
        regexp_replace(start_date, '[^0-9]', '')
    into v_start
    from
        dual;

    select
        regexp_replace(end_date, '[^0-9]', '')
    into v_end
    from
        dual;

    if start_date is null
       or v_start is null then
        v_start := '12000101';
    else
        v_start := start_date;
    end if;

    if end_date is null
       or v_end is null then
        v_end := '21000101';
    else
        v_end := end_date;
    end if;

    select
        length(v_start) - length(v_end)
    into delta
    from
        dual;

    if delta > 0 then
        v_start := substr(v_start,
                          1,
                          length(v_start) - delta);
    elsif delta < 0 then
        v_end := substr(v_end,
                        1,
                        length(v_end) + delta); --negative number
    end if;

    select
        to_timestamp(
            case
                when length(v_start) = 8  then
                    v_start || '010001'
                when length(v_start) = 4  then
                    v_start || '0101000001'
                when length(v_start) = 6  then
                    v_start || '01000001'
                when length(v_start) < 4  then
                    null
                when length(v_start) > 14 then
                    substr(v_start, 1, 14)
                else
                    v_start
            end,
                     'YYYYMMDDHH24MISS')
    into startd
    from
        dual;

    select
        to_timestamp(
            case
                when length(v_end) = 8  then
                    v_end || '235959'
                when length(v_end) = 4  then
                    v_end || '1231235959'
                when length(v_end) = 6  then
                    v_end || '28235959'
                when length(v_end) < 4  then
                    null
                when length(v_end) > 14 then
                    substr(v_end, 1, 14)
                else
                    v_end
            end,
                     'YYYYMMDDHH24MISS')
    into endd
    from
        dual;

    if startd <= endd then
        return 1;
    else
        return null;
    end if;
exception
    when others then
        return null;
end;
/

