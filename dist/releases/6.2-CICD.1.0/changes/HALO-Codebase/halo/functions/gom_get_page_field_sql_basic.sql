-- liquibase formatted sql
-- changeset HALO:1764243470007 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_page_field_sql_basic.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_page_field_sql_basic.sql:null:8be02f2963d137de5fc8cfb4f17a7de0f8615cbe:create

create or replace function halo.gom_get_page_field_sql_basic (
    p_page_id number
) return clob 
------------------------------------------------ 
-- Purpose:            Returns a SQL that will dynamically retrieve all columns and column headers for a specific page - in normalized format (not decoded) 
-- Input/Output:        
    -- page_id:        ID of the child page      
-- Changes:            1.0, 2019-08-23 Created (PSP) 
------------------------------------------------ 
 as

    p_item_source apex_application_page_items.item_source%type;
    field_label   apex_application_page_items.item_name%type;
    list_of_value apex_application_page_items.lov_named_lov%type;
    field_type    apex_application_page_items.display_as_code%type;
    lov_named_lov varchar2(255);
    return_sql    clob;
    i             number;
    col_prefix    varchar2(3);
    cursor page_items is
    select
        item_name label,
        display_as_code,
        lov_named_lov,
        item_source
    from
        apex_application_page_items
    where
        label is not null
        and page_id = p_page_id
        and application_id = gom_get_common_profile_value('Core config', 'Application Id')
    order by
        region asc,
        display_sequence asc;

begin
    i := 0;
    for rec in page_items loop
        i := i + 1;
        col_prefix := '';
        return_sql := return_sql
                      || rec.item_source
                      || ' as "'
                      || col_prefix
                      || rec.label
                      || '", ';

    end loop;

    return 'select gm.MASTER_ID, gm.MASTER_URL, GM.MASTER_DESCRIPTION, GM.MASTER_NOTES, gm.MASTER_TITLE, gm.MASTER_TYPE, gm.MASTER_ORGENTITY_ID, '
           || trim(trailing ', ' from return_sql)
           || ' from gom_process_child join gom_process_master gm on gm.master_id = child_id where child_current_revision = 1 and nvl(master_deactivated, 0) = 0 page_id = '
           || p_page_id;
end;
/

