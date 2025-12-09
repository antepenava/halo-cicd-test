-- liquibase formatted sql
-- changeset HALO:1764243467914 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_child_field_sql_with_crossref.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_child_field_sql_with_crossref.sql:null:af846bd54cdf5fb191899e7191222cbdc4a98301:create

create or replace function halo.gom_get_child_field_sql_with_crossref (
    p_page_id number
) return clob 
------------------------------------------------ 
-- Purpose:            Returns a SQL that will dynamically retrieve all columns and column headers for a specific child pages (Specific for programmes) 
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
                    upper(label),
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
        and region not in ( 'Basic information', 'Requirement verbatim and notes' )
        and page_id = p_page_id
        and application_id = gom_get_common_profile_value('Core config', 'Application Id')
        and item_source in ( 'CHILD_CHAR255_1', 'CHILD_CHAR255_10', 'CHILD_CHAR255_11', 'CHILD_CHAR255_12', 'CHILD_CHAR255_13',
                             'CHILD_CHAR255_14', 'CHILD_CHAR255_15', 'CHILD_CHAR255_16', 'CHILD_CHAR255_17', 'CHILD_CHAR255_18',
                             'CHILD_CHAR255_19', 'CHILD_CHAR255_2', 'CHILD_CHAR255_20', 'CHILD_CHAR255_21', 'CHILD_CHAR255_22',
                             'CHILD_CHAR255_23', 'CHILD_CHAR255_24', 'CHILD_CHAR255_25', 'CHILD_CHAR255_26', 'CHILD_CHAR255_27',
                             'CHILD_CHAR255_28', 'CHILD_CHAR255_29', 'CHILD_CHAR255_3', 'CHILD_CHAR255_30', 'CHILD_CHAR255_31',
                             'CHILD_CHAR255_32', 'CHILD_CHAR255_33', 'CHILD_CHAR255_34', 'CHILD_CHAR255_35', 'CHILD_CHAR255_36',
                             'CHILD_CHAR255_37', 'CHILD_CHAR255_38', 'CHILD_CHAR255_39', 'CHILD_CHAR255_4', 'CHILD_CHAR255_40',
                             'CHILD_CHAR255_5', 'CHILD_CHAR255_6', 'CHILD_CHAR255_7', 'CHILD_CHAR255_8', 'CHILD_CHAR255_9',
                             'CHILD_CHAR4000_1', 'CHILD_CHAR4000_10', 'CHILD_CHAR4000_2', 'CHILD_CHAR4000_3', 'CHILD_CHAR4000_4',
                             'CHILD_CHAR4000_5', 'CHILD_CHAR4000_6', 'CHILD_CHAR4000_7', 'CHILD_CHAR4000_8', 'CHILD_CHAR4000_9',
                             'CHILD_CLOB', 'CHILD_CLOB_1', 'CHILD_CLOB_2', 'CHILD_CURRENT_REVISION', 'CHILD_DATE_1',
                             'CHILD_DATE_10', 'CHILD_DATE_2', 'CHILD_DATE_3', 'CHILD_DATE_4', 'CHILD_DATE_5',
                             'CHILD_DATE_6', 'CHILD_DATE_7', 'CHILD_DATE_8', 'CHILD_DATE_9', 'CHILD_ID',
                             'CHILD_NUM_1', 'CHILD_NUM_10', 'CHILD_NUM_11', 'CHILD_NUM_12', 'CHILD_NUM_13',
                             'CHILD_NUM_14', 'CHILD_NUM_15', 'CHILD_NUM_16', 'CHILD_NUM_17', 'CHILD_NUM_18',
                             'CHILD_NUM_19', 'CHILD_NUM_2', 'CHILD_NUM_20', 'CHILD_NUM_21', 'CHILD_NUM_22',
                             'CHILD_NUM_23', 'CHILD_NUM_24', 'CHILD_NUM_25', 'CHILD_NUM_26', 'CHILD_NUM_27',
                             'CHILD_NUM_28', 'CHILD_NUM_29', 'CHILD_NUM_3', 'CHILD_NUM_30', 'CHILD_NUM_4',
                             'CHILD_NUM_5', 'CHILD_NUM_6', 'CHILD_NUM_7', 'CHILD_NUM_8', 'CHILD_NUM_9',
                             'CHILD_REVISION', 'CHILD_TIMESTAMP_1', 'CHILD_TIMESTAMP_2', 'CHILD_TIMESTAMP_3', 'CHILD_TIMESTAMP_4',
                             'CHILD_UNIQUE_ID', 'PAGE_ID' )
    order by
        region asc,
        display_sequence asc;

begin
    i := 0;
    for rec in page_items loop
        i := i + 1;
        col_prefix := to_char(i)
                      || '-';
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

    return 'select gm.master_id as "Record ID", gm.MASTER_TITLE as "Title", gm.TYPE as "Record type", gm.ORGENTITY as "Organization (Access)", gm.PRODUCT as "Product (Access)", gm.TERRITORY as "Territory (Access)", gm.STUDY as "Study (Access)", gm.PROCESS as "Core process", gm.WF_NAME as "Workflow", gm.DEST_ORGENTITY as "Destination", '
           || ' cross.organizations as "Involved organization", cross.products as "Products", cross.studies as "Studies", cross.territories as "Territories", cross.roles as "Roles", '
           || trim(trailing ', ' from return_sql)
           || ', DECODE(MASTER_WORKFLOW_COMPLETE, 1, ''Yes'', ''No'') as "Final approved" from gom_process_child join view_gom_process_master gm on gm.master_id = child_id '
           || ' left join (SELECT MASTER_ID, MASTER_REVISION, APEX_ITEM.TEXT_FROM_LOV(ORGENTITY_LIST, ''ORGENTITIES'', NULL) organizations, GOM_GET_MULTI_VAL_LOV(STUDY_LIST, ''STUDIES'') studies, GOM_GET_MULTI_VAL_LOV(PRODUCT_LIST, ''PRODUCTS'') PRODUCTS, GOM_GET_MULTI_VAL_LOV(TERRITORY_LIST, ''TERRITORIES'') TERRITORIES, APEX_ITEM.TEXT_FROM_LOV(CUSTOM_1, ''SDEA_PARTY_ROLES'', NULL) ROLES FROM GOM_PROCESS_CROSSREF) cross '
           || ' on cross.master_id = gm.master_id and cross.master_revision = gm.revision'
           || ' where child_current_revision = 1 and GOM_MASTER_ACCESS(child_id) > 0 and page_id = '
           || p_page_id;

end;
/

