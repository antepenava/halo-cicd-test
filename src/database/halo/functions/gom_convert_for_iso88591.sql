create or replace function halo.gom_convert_for_iso88591 (
    inputstring in clob
) return clob is 
------------------------------------------------ 
-- Purpose:            This function replaces special characters (as defined in code list), with substitution characters
-- Input/Output:       inputstring: text string to process - returns a string where special characters are substituted
-- Version:            1.0, 2021-03-29
-- Changes:            Created (PSP) 
------------------------------------------------ 

    cursor l_substitutions is
    select
        lv_charval1,
        lv_charval2
    from
        gom_lv
    where
        lv_refid = 150;

    l_output clob;
begin
    l_output := inputstring;
    for subst in l_substitutions loop
        l_output := replace(l_output, subst.lv_charval1, subst.lv_charval2);
    end loop;

    return l_output;
end;
/


-- sqlcl_snapshot {"hash":"91f68eef848e0c7dd9253f6c8db9ad0d9d3127a8","type":"FUNCTION","name":"GOM_CONVERT_FOR_ISO88591","schemaName":"HALO","sxml":""}