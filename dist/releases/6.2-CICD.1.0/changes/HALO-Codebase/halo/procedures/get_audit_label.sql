-- liquibase formatted sql
-- changeset HALO:1764246454993 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\get_audit_label.sql
-- sqlcl_snapshot src/database/halo/procedures/get_audit_label.sql:null:0e5381f1599cc0aee03aedbc548eb8a6c221e538:create

create or replace procedure halo.get_audit_label (
    p_item_name        in varchar2 default null,
    p_page_id          in varchar2,
    p_label            out varchar2,
    p_interactive_grid number default 0,
    p_source_name      in varchar2 default null
) as 
------------------------------------------------ 
-- Purpose:            Gets the decoded label for items to be used in the audit log (as field label value) 
-- Input/Output:       p_item_name: Name of the APEX item being audited. For interactive grids, provide the name of the column 
--                     p_page_id: ID of the APEX page 
--                     p_label: The label to use in the Audit log 
--                     p_interactive_grid: 1: Use logic for interactive grid columns, else use logic for normal page items. 
-- Changes:            1.0, 2019-11-24 Created (PSP) 
--                     2.0, 2020-01-26 PSP Added support for interactive grid columns 
--                     3.0, 2020-02-21 PSP Updated to align label with the labels retrieved in Get_audit_value (HALO 2.2) 
--                     4.0, 2021-05-19 PSP added p_source_name
------------------------------------------------  
    l_field_label apex_application_page_items.label%type;
    l_app_id      number := gom_get_common_profile_value('Core config', 'Application Id');
begin
    if
        p_interactive_grid = 0
        and p_item_name is not null
    then
        begin
            select
                region
                || ' > '
                || label
            into p_label
            from
                apex_application_page_items
            where
                    rownum = 1
                and page_id = p_page_id
                and application_id = l_app_id
                and item_name = p_item_name;

        exception
            when no_data_found then
                p_label := 'Field label not found';
        end;

    elsif
        p_interactive_grid = 0
        and p_source_name is not null
    then
        begin
            select
                region
                || ' > '
                || label
            into p_label
            from
                apex_application_page_items
            where
                    rownum = 1
                and page_id = p_page_id
                and application_id = l_app_id
                and item_source = p_source_name;

        exception
            when no_data_found then
                p_label := 'Field label not found';
        end;
    elsif p_interactive_grid = 1 then
        begin
            select
                col.region_name
                || ' > '
                || col.heading
            into p_label
            from
                apex_appl_page_ig_columns col
            where
                    col.page_id = p_page_id
                and col.source_expression = p_source_name
                and col.application_id = l_app_id
                and rownum = 1;

        exception
            when no_data_found then
                p_label := 'Field label not found';
        end;
    end if;
end;
/

