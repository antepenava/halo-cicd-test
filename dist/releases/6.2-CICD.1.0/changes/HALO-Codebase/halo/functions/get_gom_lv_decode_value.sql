-- liquibase formatted sql
-- changeset HALO:1764324109740 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_gom_lv_decode_value.sql
-- sqlcl_snapshot src/database/halo/functions/get_gom_lv_decode_value.sql:null:dcd4019fc5fedc758afb9a07622c32e2b497fcad:create

create or replace function halo.get_gom_lv_decode_value (
    p_refid    in number,
    p_lov_name varchar2,
    p_value    varchar2
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Gets the decoded value of a GOM_LV list entry 
-- Input/Output:       p_refid: ID of the list value, p_lov_name: Name of the list of value to use for decoding, p_value: value to decode 
--                     returns: decoded value (input value if no decoding is made / i.e. if decoding is not relevant or if decoding fails) 
-- Version:            1.0, 2020-04-10 PSP Created (HALO 2.2) 
------------------------------------------------ 
    l_sql          varchar2(4000);
    l_decode_value varchar2(4000);
begin 
   
  -- Get code list query (if avaialble)  
    if p_lov_name is not null then
        begin
            l_decode_value := apex_item.text_from_lov(p_value, p_lov_name, '');
        exception
            when no_data_found then
                return 'GET_GOM_LV_DECODE_VALUE: Unable to decode value (LOV error) '
                       || p_lov_name
                       || ' - '
                       || sqlerrm;
        end;

        return l_decode_value;
    else
        return p_value;
    end if;

    return p_value;
exception
    when others then
        return 'GET_GOM_LV_DECODE_VALUE: Unable to decode value (LOV error) '
               || p_lov_name
               || ' - '
               || sqlerrm;
end;
/

