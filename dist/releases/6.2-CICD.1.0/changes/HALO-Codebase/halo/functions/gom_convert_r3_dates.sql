-- liquibase formatted sql
-- changeset HALO:1764243456308 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_convert_r3_dates.sql
-- sqlcl_snapshot src/database/halo/functions/gom_convert_r3_dates.sql:null:9e9ca098a483e0737481154281eb70552a5f3d3b:create

create or replace function halo.gom_convert_r3_dates (
    p_inputstring in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Converts R3 timestamps to CIOMS dates
-- Changes             08-05-2024 PSP Created                      
------------------------------------------------ 
    l_date varchar2(100);
begin
    select
        case
            when validate_conversion(p_inputstring as
                date, 'YYYY') = 1             then
                '??-??-'
                || to_char(to_date(p_inputstring, 'YYYY'), 'YYYY')
            when validate_conversion(p_inputstring as
                date, 'YYYYMM') = 1           then
                '??-'
                || to_char(to_date(p_inputstring, 'YYYYMM'), 'Mon-YYYY')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDD') = 1         then
                to_char(to_date(p_inputstring, 'YYYYMMDD'), 'DD-Mon-YYYY')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24MI') = 1   then
                to_char(to_date(p_inputstring, 'YYYYMMDDHH24MI'), 'DD-Mon-YYYY HH24:MI')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24MI') = 1   then
                to_char(to_date(p_inputstring, 'YYYYMMDDHH24MI'), 'DD-Mon-YYYY HH24:MI')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24MI') = 1   then
                to_char(to_date(p_inputstring, 'YYYYMMDDHH24MI'), 'DD-Mon-YYYY HH24:MI')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24MISS') = 1 then
                to_char(to_date(p_inputstring, 'YYYYMMDDHH24MISS'), 'DD-Mon-YYYY HH24:MI:SS')
            else
                p_inputstring
        end
    into l_date
    from
        dual;

    return l_date;
end;
/

