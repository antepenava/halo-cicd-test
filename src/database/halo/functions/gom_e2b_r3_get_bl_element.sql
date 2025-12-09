create or replace function halo.gom_e2b_r3_get_bl_element (
    p_type  varchar2,
    p_value varchar2
) return xmltype as 
------------------------------------------------ 
-- Purpose:            Generates XML type for boolean values including handling of Null flavours
-- Input/Output:       
-- Changes:            1.0, 12-sep-2020 PSP, HALO 2.3
--                     2.0, 04-May-2021 PSP, removed use of truex
------------------------------------------------ 

    item xmltype;
begin
  -- NF
    if gom_e2b_r3_is_null_flavor(p_value) = 1 then
        select
            xmlelement(
                "value",
                xmlattributes(
                    p_type as "xsi:type",
                    p_value as "nullFlavor"
                )
            )
        into item
        from
            dual;
  
  -- Normal value
    else
        select
            xmlelement(
                "value",
                xmlattributes(
                    p_type as "xsi:type",
                    p_value as "value"
                )
            )
        into item
        from
            dual;

    end if;

    return item;
end;
/


-- sqlcl_snapshot {"hash":"64b55f9b5b24816b8e076c4970bd3f1c05c88dea","type":"FUNCTION","name":"GOM_E2B_R3_GET_BL_ELEMENT","schemaName":"HALO","sxml":""}