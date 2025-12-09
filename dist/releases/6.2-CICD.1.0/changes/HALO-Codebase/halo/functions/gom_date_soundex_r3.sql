-- liquibase formatted sql
-- changeset HALO:1764243457440 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_date_soundex_r3.sql
-- sqlcl_snapshot src/database/halo/functions/gom_date_soundex_r3.sql:null:7ef42c8b8371b060f7ef4785569b429124e712cb:create

create or replace function halo.gom_date_soundex_r3 (
    p_date_string varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Convert dates to date format using a flexible format - returns R3 dates
-- Input/Output:        
-- Version:            1.0, 2021-02-26 PSP 
------------------------------------------------ 
    l_date varchar2(20);
begin
    select
        result
    into l_date
    from
        (
  -- Test different formats
            select
                to_char(to_date(p_date_string, 'yyyy-mon-dd'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{4}-[[:alpha:]]{3}-[0-9]{1,2}$' )
            union
            select
                to_char(to_date(p_date_string, 'yyyy-mm-dd'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}$' )
            union
            select
                to_char(to_date(p_date_string, 'yyyy.mon.dd'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{4}.[[:alpha:]]{3}.[0-9]{1,2}$' )
            union
            select
                to_char(to_date(p_date_string, 'yyyy.mm.dd'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{4}.[0-9]{1,2}.[0-9]{1,2}$' )
            union
            select
                to_char(to_date(p_date_string, 'dd-mm-yyyy'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{1,2}-[0-9]{1,2}-[0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'dd-mon-yyyy'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{1,2}-[[:alpha:]]{3}-[0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'mm/dd/yyyy'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'dd mon yyyy'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[0-9]{1,2} [[:alpha:]]{3} [0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'mon dd yyyy'), 'YYYYMMDD') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '[[:alpha:]]{3} [0-9]{1,2} [0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'yyyy'), 'YYYY') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '^[0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'mon yyyy'), 'YYYYMM') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '^[[:alpha:]]{3} [0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'mon-yyyy'), 'YYYYMM') result
            from
                dual
            where
                regexp_like ( p_date_string,
                              '^[[:alpha:]]{3}-[0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'month dd, yyyy'), 'YYYY')
            from
                dual
            where
                regexp_like ( p_date_string,
                              '\w+ [0-9]{1,2}, [0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'month yyyy'), 'YYYYMM')
            from
                dual
            where
                regexp_like ( p_date_string,
                              '^\w+ [0-9]{4}$' )
            union
            select
                to_char(to_date(p_date_string, 'month dd yyyy'), 'YYYY')
            from
                dual
            where
                regexp_like ( p_date_string,
                              '\w+ [0-9]{1,2} [0-9]{4}$' )
        )
    where
        rownum = 1 /* Get first match */;

    return l_date;
exception
    when others then
        return null;
end;
/

