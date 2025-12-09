-- liquibase formatted sql
-- changeset HALO:1764243469948 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_page_field_sql.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_page_field_sql.sql:null:240ac72d297bd54ad3e06b71bbfdad63155e4a7c:create

create or replace function halo.gom_get_page_field_sql (
    p_page_id number
) return clob 
------------------------------------------------ 
-- Purpose:            Returns a SQL that will dynamically retrieve all columns and column headers for a specific page 
-- Input/Output:        
    -- page_id:        ID of the child page      
-- Changes:            1.0, 2019-08-23 Created (PSP) 
------------------------------------------------ 
 as

    p_item_source apex_application_page_items.item_source%type;
    field_label   apex_application_page_items.label%type;
    list_of_value apex_application_page_items.lov_named_lov%type;
    field_type    apex_application_page_items.display_as_code%type;
    lov_named_lov varchar2(255);
    return_sql    clob;
    i             number;
    col_prefix    varchar2(3);
    cursor page_items is
    select
        trim(replace(
            replace(
                substr(
                    upper(item_name),
                    1,
                    60
                ),
                ':',
                ''
            ),
            '"',
            ''
        )) label,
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
        col_prefix := null;
        if
            rec.lov_named_lov is not null
            and rec.display_as_code = 'NATIVE_SHUTTLE'
        then
            return_sql := return_sql
                          || 'GOM_GET_MULTI_VAL_LOV('
                          || rec.item_source
                          || ', '''
                          || rec.lov_named_lov
                          || ''') as "'
                          || col_prefix
                          || rec.label
                          || '", ';
        elsif
            rec.lov_named_lov is not null
            and rec.display_as_code = 'NATIVE_SELECT_LIST'
        then
            return_sql := return_sql
                          || 'APEX_ITEM.TEXT_FROM_LOV('
                          || rec.item_source
                          || ', '''
                          || rec.lov_named_lov
                          || ''', null) as "'
                          || col_prefix
                          || rec.label
                          || '", ';
        elsif
            rec.lov_named_lov is not null
            and rec.display_as_code = 'NATIVE_RADIOGROUP'
        then
            return_sql := return_sql
                          || 'GOM_GET_MULTI_VAL_LOV('
                          || rec.item_source
                          || ', '''
                          || rec.lov_named_lov
                          || ''') as "'
                          || col_prefix
                          || rec.label
                          || '", ';
        elsif
            rec.lov_named_lov is not null
            and rec.display_as_code = 'NATIVE_CHECKBOX'
        then
            if rec.lov_named_lov = 'CHECKBOX_NO_DISPLAY_VALUE' then
                return_sql := return_sql
                              || 'decode('
                              || rec.item_source
                              || ', 1, ''Yes'', '''') as "'
                              || col_prefix
                              || rec.label
                              || '", ';

            else
                return_sql := return_sql
                              || 'GOM_GET_MULTI_VAL_LOV('
                              || rec.item_source
                              || ', '''
                              || rec.lov_named_lov
                              || ''') as "'
                              || col_prefix
                              || rec.label
                              || '", ';
            end if;
        else
            return_sql := return_sql
                          || rec.item_source
                          || ' as "'
                          || col_prefix
                          || rec.label
                          || '", ';
        end if;

    end loop;

    return 'select gm.master_id as "MASTER_ID", gm.MASTER_TITLE as "MASTER_TITLE", gm.TYPE as "TYPE", gm.masteR_type "TYPE_ID", gm.ORGENTITY as "ORGANIZATION", gm.MASTER_ORGENTITY_ID "ORGENTITY_ID", 
gm.PRODUCT as "PRODUCT", gm.TERRITORY as "TERRITORY", gm.STUDY as "STUDY", gm.PROCESS as "PROCESS", gm.WF_NAME as "WORKFLOW", gm.master_wf_id as "WF_ID", gm.DEST_ORGENTITY as "DESTINATION", gm.MASTER_ORGENTITY_DEST_ID as "MASTER_ORGENTITY_DEST_ID", DECODE(MASTER_WORKFLOW_COMPLETE, 1, ''Yes'', ''No'') as "FINAL_APPROVED", '
           || trim(trailing ', ' from return_sql)
           || ' from gom_process_child join view_gom_process_master gm on gm.master_id = child_id where child_current_revision = 1 and page_id = '
           || p_page_id;
end;
/

