-- liquibase formatted sql
-- changeset HALO:1764243470569 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_query_type_value.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_query_type_value.sql:null:753dfe65ef8f0d9d259af0e4abe925578bd30b67:create

create or replace function halo.gom_get_query_type_value (
    parameter in number,
    key       in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns a QUERY_TYPE_VALUE
-- Input/Output:       parameter: REF_ID
--                                
-- Version:            1.0, 2024-03-26 
-------------------------------------------------  
    output gom_lv.lv_charval1%type;
begin
    select
        lv_charval1
    into output
    from
        gom_lv
    where
            lv_refid = parameter
        and lv_numval1 = key;

    return output;
exception
    when others then
        return 'Failed to get value';
end;
/

