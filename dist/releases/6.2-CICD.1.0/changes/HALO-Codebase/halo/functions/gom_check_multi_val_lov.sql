-- liquibase formatted sql
-- changeset HALO:1764243452754 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_check_multi_val_lov.sql
-- sqlcl_snapshot src/database/halo/functions/gom_check_multi_val_lov.sql:null:d9d49d88ec99e9a0caad1e6da06676f3ed4dfaed:create

create or replace function halo.gom_check_multi_val_lov (
    multivaluestring in varchar2,
    check_value      in varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Cheks if a value is selected in a multi-lov field. Returns 1 if match and 0 if no match 
-- Input/Output:       multiValueString: Valued from multi-select list, check_value: value to check 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 22-apr-2020 PSP: Updated to return 0 for blank input values (HALO 2.2) 
------------------------------------------------  
    check_result number;
begin
    if check_value is not null then
        check_result := instr(':'
                              || nvl(multivaluestring, '')
                              || ':',
                              ':'
                              || nvl(check_value, '')
                              || ':');

        if nvl(check_result, 0) > 0 then
            return 1;
        else
            return 0;
        end if;

    else
        return 0;
    end if;
end;
/

