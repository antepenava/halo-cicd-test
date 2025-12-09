-- liquibase formatted sql
-- changeset HALO:1764243469500 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_multi_val_lov.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_multi_val_lov.sql:null:ab896a795c48759b04a50e572d841ee10f079a8c:create

create or replace function halo.gom_get_multi_val_lov (
    multivaluestring in varchar2,
    lov              in varchar2,
    lov_sql          in varchar2 default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns selected values in a multi-select list as a concatenated string (separated by ;) 
-- Input/Output:       multiValueString: Valued from multi-select list, lov: Name of the shared list of value 
-- Version:            2.0 
-- Changes:            1.0 2018-02-03, Created (PSP) 
--                     2.0 2019-08-05 (PSP) updated to use apex_string.split function instead of regular expressions 
--                     3.0 2021-07-29 (Author: PSP, Reviewer: PKR) updated the call to GOM_TEXT_FOM_LOV (removed to_number call) - JIRA: HAL-10 (HALO 3.0.1)
--
------------------------------------------------  
    resultstring      varchar2(4000);
    singlelovvaluenum number;
    lovs              apex_t_varchar2;
begin
    begin
        lovs := apex_string.split(multivaluestring, ':');
        for i in 1..lovs.count loop
            resultstring := resultstring
                            || gom_text_from_lov((lovs(i)),
                                                 lov,
                                                 '',
                                                 lov_sql)
                            || '; ';
        end loop;

    exception
        when others then
            return 'Unable to decode list values ('
                   || multivaluestring
                   || '), List: '
                   || lov
                   || ', Error message: '
                   || sqlerrm;
    end;

    return trim(trailing ';' from trim(trailing ' ' from resultstring));
end;
/

