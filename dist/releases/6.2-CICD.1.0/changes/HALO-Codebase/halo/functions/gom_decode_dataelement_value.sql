-- liquibase formatted sql
-- changeset HALO:1764243457552 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_decode_dataelement_value.sql
-- sqlcl_snapshot src/database/halo/functions/gom_decode_dataelement_value.sql:null:08f4e881d45c6da4afa8e83744f7c9e44cdfd620:create

create or replace function halo.gom_decode_dataelement_value (
    p_value           clob,
    p_dataelementname varchar2
) return clob is
------------------------------------------------ 
-- Purpose:            Converts a value to the decode value based on configured code lists in the Dataelements list
-- Input/Output:        
-- Version:            1.0, 2022-08-24 PSP, JIRA HLP-2008
--                     2.0, 2023-01-06 PSP, https://insife.atlassian.net/browse/HLP-3355         
--                     3.0  2024-02-14 PSP, HLP-8014: Added new unique element name attribute support  
--                     4.0, 2024-04-04 PSP, HLP-8617 Added Clob support
------------------------------------------------ 
    l_decodesql    varchar2(4000);
    l_decodedvalue clob;
begin 
    -- Get sql to decode the value for the relevant dataelement
    begin
        select
            lv_charval7
        into l_decodesql
        from
            gom_lv
        where
                lv_refid = 103 -- Dataelements
            and ( lv_charval1 = p_dataelementname
                  or lv_charval3 = p_dataelementname );

    exception
        when others then
            return p_value;
    end;

    begin
        if
            l_decodesql is not null
            and dbms_lob.getlength(p_value) <= 4000
        then
            execute immediate l_decodesql
            into l_decodedvalue
                using to_char(p_value);
        else
            return p_value;
        end if;

    exception
        when others then
            return p_value;
    end;

    return l_decodedvalue;
end;
/

