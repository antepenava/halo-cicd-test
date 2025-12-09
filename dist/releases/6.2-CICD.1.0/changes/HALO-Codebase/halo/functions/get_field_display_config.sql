-- liquibase formatted sql
-- changeset HALO:1764243448694 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_field_display_config.sql
-- sqlcl_snapshot src/database/halo/functions/get_field_display_config.sql:null:7372094ee787793462dfed6b28c424a7da71f90b:create

create or replace function halo.get_field_display_config (
    p_page_id     in number,
    p_workflow_id in number,
    p_item_name   in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Checks the configuration of field items (show/hide) 
-- Input/Output:       p_page_id: ID of the field page, p_workflow_id: ID of the workflow, p_item_name: Name of the item 
--                     returns: 1 if field should be displayed (default) 
-- Changes:            2020-03-30 1.0, Created (PSP). HALO 2.2 
-- ------------------------------------------------------------------------------------
-- 2023-01-15 PSP: !! Please note this is a legacy function which should not be used - use GOM_FIELD_DISPLAY_FILTER INSTEAD!
------------------------------------------------ 
    l_showhide number := 1;
begin
    begin
        select
            lv_numval3
        into l_showhide
        from
            gom_lv
        where
                lv_refid = 1000
            and lv_numval1 = p_page_id
            and nvl(lv_numval2, 0) = nvl(p_workflow_id, 0)
            and lv_charval1 = p_item_name;

    exception
        when no_data_found then
            return 1; -- Show per default 
    end;

    return l_showhide;
end;
/

