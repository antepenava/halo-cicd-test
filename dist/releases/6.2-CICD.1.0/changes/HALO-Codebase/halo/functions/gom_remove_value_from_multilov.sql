-- liquibase formatted sql
-- changeset HALO:1764246098120 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_remove_value_from_multilov.sql
-- sqlcl_snapshot src/database/halo/functions/gom_remove_value_from_multilov.sql:null:4baf68919697309fce061340bae819ddef56300a:create

create or replace function halo.gom_remove_value_from_multilov (
    multivaluestring in varchar2,
    val              in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Removes a value from a multi lov string 
-- Input/Output:       multiValueString: Valued from multi-select list, val: Value to remove 
-- Version:            1.0 
-- Changes:            1.0 2019-10-06, Created (PSP) 
------------------------------------------------  
    resultstring      varchar2(4000);
    singlelovvaluenum number;
    lovs              apex_t_varchar2;
begin
    begin
        lovs := apex_string.split(multivaluestring, ':');
        for i in 1..lovs.count loop
            if lovs(i) <> val then
                resultstring := resultstring
                                || lovs(i)
                                || ':';
            end if;
        end loop;

    exception
        when others then
            return 'Unable to remove value ('
                   || val
                   || '), from the list '
                   || multivaluestring
                   || ', Error message: '
                   || sqlerrm;
    end;

    return trim(trailing ':' from trim(trailing ' ' from resultstring));
end;
/

