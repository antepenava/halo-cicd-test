-- liquibase formatted sql
-- changeset HALO:1764324124873 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_loc_label.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_loc_label.sql:null:2031810b0eaa3eae954f429cb0b2fba8cff1dc09:create

create or replace function halo.gom_get_loc_label (
    p_label    in varchar2 default null,
    p_language in varchar2 default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            This function returns the local language lable from LOV
-- Input/Output:       p_label: LOC Label 
-- Changes:             2024-06-28 (MM) Created for (HALO 6.0) 
------------------------------------------------  
    l_result varchar2(4000);
begin
    begin 
    
    --select LV_CHARVAL2 into l_result from gom_lv where lv_refid=104534 and LV_CHARVAL1 = 	(select to_char(LV_NUMVAL1) from gom_lv where lv_refid=103 and LV_CHARVAL1=p_label );
    --Updated Dataelement as free text and now no need to map with Dataelements which is lv_refid=103
        select
            lv_charval2
        into l_result
        from
            gom_lv
        where
                lv_refid = 104534
            and lv_charval1 = p_label
            and lv_language_code = p_language; -- HLP-9936
    exception
        when others then
            null;
    end;

    return l_result;
end;
/

