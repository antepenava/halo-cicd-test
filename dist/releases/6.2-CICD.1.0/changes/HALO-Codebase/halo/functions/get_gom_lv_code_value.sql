-- liquibase formatted sql
-- changeset HALO:1764243449015 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_gom_lv_code_value.sql
-- sqlcl_snapshot src/database/halo/functions/get_gom_lv_code_value.sql:null:db4316bc1ddc9800b36d52900f802ebca7e817f1:create

create or replace function halo.get_gom_lv_code_value (
    p_refid    in number,
    p_num_val2 number,
    p_value    varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Gets the coded value of a GOM_LV list entry 
-- Input/Output:       p_refid: ID of the list value, p_lov_name: Name of the list of value to use for decoding, p_value: value to decode 
--                     returns: decoded value (input value if no decoding is made / i.e. if decoding is not relevant or if decoding fails) 
-- Version:            1.0, 2020-04-10 PSP Created (HALO 2.2) 
------------------------------------------------ 
    l_code_value number := 0;
begin 
  -- Get code list query (if avaialble)  
    if
        p_refid is not null
        and p_num_val2 is not null
        and p_value is not null
    then
        begin
            select
                lv_numval1
            into l_code_value
            from
                gom_lv
            where
                    lv_refid = p_refid
                and lv_numval2 = p_num_val2
                and upper(lv_charval1) = upper(p_value);

        exception
            when no_data_found then
                return l_code_value;
        end;
    end if;

    return l_code_value;
end get_gom_lv_code_value;
/

