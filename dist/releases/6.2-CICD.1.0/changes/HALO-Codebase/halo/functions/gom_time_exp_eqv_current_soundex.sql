-- liquibase formatted sql
-- changeset HALO:1764246100003 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_time_exp_eqv_current_soundex.sql
-- sqlcl_snapshot src/database/halo/functions/gom_time_exp_eqv_current_soundex.sql:null:18c8f469eb5bd14ca04db43431423ea509153103:create

create or replace function halo.gom_time_exp_eqv_current_soundex (
    p_date_string varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Checks if a time expression (i.e. currently) expression corresponds to "currently" / "today" / "now" etc. Handles wrong spelling via soundex.
-- Input/Output:       Returns 1 if the expression corresponds to current
-- Version:            1.0, 2021-02-26 PSP 
------------------------------------------------ 
    l_soundexdate varchar2(100) := soundex(p_date_string);
begin
    if l_soundexdate = soundex('currently') then
        return 1;
    elsif l_soundexdate = soundex('today') then
        return 1;
    elsif l_soundexdate = soundex('now') then
        return 1;
    elsif l_soundexdate = soundex('at current') then
        return 1;
    elsif l_soundexdate = soundex('current') then
        return 1;
    elsif l_soundexdate = soundex('present') then
        return 1;
    elsif l_soundexdate = soundex('at the moment') then
        return 1;
    else
        return 0;
    end if;
exception
    when others then
        return null;
end;
/

