-- liquibase formatted sql
-- changeset HALO:1764243452860 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_check_multi_val_lov_order.sql
-- sqlcl_snapshot src/database/halo/functions/gom_check_multi_val_lov_order.sql:null:75329368bdd10d86d5e17b25c2b309e89985cd69:create

create or replace function halo.gom_check_multi_val_lov_order (
    multivaluestring in varchar2,
    check_value      in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Cheks if a value is selected in a multi-lov field. Returns the location of the value (can be used to sort). Returns 0 if not found 
-- Input/Output:       multiValueString: Valued from multi-select list, check_value: value to check 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    check_result number;
begin
    check_result := instr(':'
                          || multivaluestring
                          || ':', ':'
                                  || check_value
                                  || ':');

    if nvl(check_result, 0) > 0 then
        return check_result;
    else
        return 0;
    end if;

end;
/

