-- liquibase formatted sql
-- changeset HALO:1764324673084 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\auditing.sql
-- sqlcl_snapshot src/database/halo/package_bodies/auditing.sql:null:010906f779b012077be9efd88a482262105cb63c:create

create or replace package body halo.auditing as
/******************************************************************************
   NAME:       AUDITING
   PURPOSE:    Auditing control and logging.
               Only applies to GUI updates (checks APP_USER)
               Old values are the values prior to being changed.
               New values are the new values set by the user.
 
   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   5.0        2024/09/20  PSP              5. Added Yes/No switch support (GOM_AUDIT_CHAR_ADD) https://insife.atlassian.net/browse/HLP-10401
   4.0        2023/01/17  PSP              4. HLP-3446: Updated logic for CHECKBOX_NO_DISPLAY_VALUE to make sure it does not fail if chararacter values are configured in CHECKBOX_NO_DISPLAY_VALUE fields.
   3.0        2022/12/13  PSP              3. HLP-2471: Added default user if blank
   2.0        2022/11/27  PSP              2. HLP-2960: Updated popup lov's to allow multi-select
   1.0        2021/08/16  lomaxd           1. Created this package body.
******************************************************************************/

    procedure set_rev_only (
        p_master_id in number
    ) is
        pragma autonomous_transaction;
    begin
        insert /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ into halo_audit_rev_only ( master_id ) values ( p_master_id );

        commit;
    end;
 
   -- TODO: This procedure can probably become a wrapper of GET_AUDIT_VALUES
    procedure get_audit_value (
        p_in_item_name        in varchar2 default null,
        p_in_page_id          in varchar2,
        p_in_value            in varchar2,
        p_in_interactive_grid in number default 0,
        p_in_master_id        in number default null,
        p_in_source_name      in varchar2 default null,
        p_out_decode_value    out varchar2,
        p_out_label           out varchar2
    ) is 
   ------------------------------------------------ 
   -- Purpose:            Gets the decoded value for items (the decoded value is inserted into the audit log to decouple the value from code list maintenance in HALO) 
   -- Input/Output:       p_in_item_name: Name of the APEX item being audited 
   --                     p_page_id: ID of the APEX page 
   --                     p_in_value: The value to decode 
   --                     p_out_decode_value: The decode value of the input value 
   --                     p_out_label: The label to use in the Audit log 
   --                     p_interactive_grid: 1: Use logic for interactive grid columns, else use logic for normal page items 
   --                     p_in_source_name: Name of source field (use this OR p_in_item_name)
   -- Changes:            1.0, 2019-11-24 Created (PSP) 
   --                     2.0, 2020-01-26 PSP Added support for interactive grid columns 
   --                     3.0, 2020-02-21 PSP Added support for child_sequence_no (HALO 2.2) 
   --                     4.0, 2020-11-22 PSP, Updated to use GOM_TEXT_FROM_LOV instead of APEX function
   --                     5.0, 2021-05-07 psp, Updated to to insert configured items into the Keyword list, added l_lov_sql
   --                     6.0, 2021-05-07 psp, added p_in_source_name
   --                     7.0, 2022-09-23 DAL, Moved into package.    
   ------------------------------------------------  
        l_field_label   apex_application_page_items.label%type;
        l_field_type    apex_application_page_items.display_as_code%type;
        l_lov_named_lov apex_application_page_items.lov_named_lov%type;
        l_lov_sql       varchar2(4000);
        l_multiselect   varchar2(100);
        l_app_id        number := gom_get_common_profile_value('Core config', 'Application Id');
    begin
        if
            p_in_interactive_grid = 0
            and p_in_item_name is not null
        then
            begin
                select
                    attribute_03,
                    region
                    || ' > '
                    || label,
                    display_as_code,
                    lov_named_lov,
                    case
                        when substr(lov_definition, 1, 1) = '.' then
                            null
                        else
                            lov_definition
                    end lov_definition
                into
                    l_multiselect,
                    p_out_label,
                    l_field_type,
                    l_lov_named_lov,
                    l_lov_sql
                from
                    apex_application_page_items
                where
                        rownum = 1
                    and page_id = p_in_page_id
                    and application_id = l_app_id
                    and item_name = p_in_item_name;

            exception
                when no_data_found then
                    p_out_label := 'Field label not found';
            end;
        elsif
            p_in_interactive_grid = 0
            and p_in_source_name is not null
        then
            begin
                select
                    attribute_03,
                    region
                    || ' > '
                    || label,
                    display_as_code,
                    lov_named_lov,
                    case
                        when substr(lov_definition, 1, 1) = '.' then
                            null
                        else
                            lov_definition
                    end lov_definition
                into
                    l_multiselect,
                    p_out_label,
                    l_field_type,
                    l_lov_named_lov,
                    l_lov_sql
                from
                    apex_application_page_items
                where
                        rownum = 1
                    and page_id = p_in_page_id
                    and application_id = l_app_id
                    and item_source = p_in_source_name;

            exception
                when no_data_found then
                    p_out_label := 'Field label not found';
            end;
        elsif p_in_interactive_grid = 1 then
            begin
                select
                    col.region_name
                    || ' > '
                    || col.heading,
                    col.item_type,
                    lov.list_of_values_name
                into
                    p_out_label,
                    l_field_type,
                    l_lov_named_lov
                from
                    apex_appl_page_ig_columns col
                    left join apex_application_lovs     lov on lov.application_id = l_app_id
                                                           and lov.lov_id = col.lov_id
                where
                        col.page_id = p_in_page_id
                    and col.application_id = l_app_id
                    and col.source_expression = p_in_source_name;

            exception
                when no_data_found then
                    p_out_label := 'Field label not found';
            end;
        end if;

        if
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_SHUTTLE'
        then
            p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_RADIOGROUP'
        then
            p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_POPUP_LOV'
            and l_multiselect = 'Y'
        then
            p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_CHECKBOX'
        then
            if nvl(l_lov_named_lov, l_lov_sql) = 'CHECKBOX_NO_DISPLAY_VALUE' then
                if p_in_value = '1' then
                    p_out_decode_value := 'Yes';
                else
                    p_out_decode_value := 'No';
                end if;

            else
                p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            end if;
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type in ( 'NATIVE_SELECT_LIST', 'NATIVE_POPUP_LOV' )
        then
            p_out_decode_value := gom_text_from_lov(p_in_value, l_lov_named_lov, null, l_lov_sql);
        else
            p_out_decode_value := p_in_value;
        end if;

    end get_audit_value;

    procedure get_audit_values (
        p_in_item_name         in varchar2 default null,
        p_in_page_id           in varchar2,
        p_in_value             in varchar2,
        p_in_interactive_grid  in number default 0,
        p_in_master_id         in number default null,
        p_in_source_name       in varchar2 default null,
        p_in_value_old         in varchar2,
        p_out_decode_value     out varchar2,
        p_out_label            out varchar2,
        p_out_decode_value_old out varchar2
    ) is 
   ------------------------------------------------ 
   -- Purpose:            Gets the decoded value for items (the decoded value is inserted into the audit log to decouple the value from code list maintenance in HALO) 
   -- Input/Output:       p_in_item_name: Name of the APEX item being audited 
   --                     p_in_page_id: ID of the APEX page 
   --                     p_in_value: The value to decode 
   --                     p_out_decode_value: The decode value of the input value 
   --                     p_out_label: The label to use in the Audit log 
   --                     p_in_interactive_grid: 1: Use logic for interactive grid columns, else use logic for normal page items 
   --                     p_in_source_name: Name of source field (use this OR p_in_item_name)
   -- Changes:            1.0, 2022-08-01 PSP, Created as a copy of GET_AUDIT_VALUE - Added support for "old" values (JIRA HLP-1904) 
   --                     2.0  2022-09-16 DAL, Moved into package, renamed and reordered parameters, cleaned :-)  
   ------------------------------------------------  
        l_field_label   apex_application_page_items.label%type;
        l_field_type    apex_application_page_items.display_as_code%type;
        l_lov_named_lov apex_application_page_items.lov_named_lov%type;
        l_lov_sql       varchar2(4000 char);
        l_app_id        number := gom_get_common_profile_value('Core config', 'Application Id');
        l_multiselect   varchar2(100);
    begin
        gom_write_log('INFO: GET_AUDIT_VALUES: p_in_item_name:  '
                      || p_in_item_name
                      || '   p_in_page_id: '
                      || p_in_page_id
                      || '  p_in_value:   '
                      || p_in_value
                      || '  p_in_interactive_grid:  '
                      || p_in_interactive_grid
                      || '  p_in_master_id:  '
                      || p_in_master_id
                      || '  p_in_source_name:  '
                      || p_in_source_name
                      || '  p_in_value_old:  '
                      || p_in_value_old
                      || '  p_out_decode_value:  '
                      || p_out_decode_value
                      || '  p_out_label:  '
                      || p_out_label
                      || '  p_out_decode_value_old:  ' || p_out_decode_value_old);
 
      -- ======== Step 1: Get the Label, Field Type, LOV Name+SQL ========
        if
            p_in_interactive_grid = 0
            and p_in_item_name is not null
        then
    
         -- Find (non-interactive grid) Item by Name
            begin
                select
                    region
                    || ' > '
                    || label,
                    display_as_code,
                    lov_named_lov,
                    case
                        when substr(lov_definition, 1, 1) = '.' then
                            null
                        else
                            lov_definition
                    end lov_definition
                into
                    p_out_label,
                    l_field_type,
                    l_lov_named_lov,
                    l_lov_sql
                from
                    apex_application_page_items
                where
                        rownum = 1
                    and page_id = p_in_page_id
                    and application_id = l_app_id
                    and item_name = p_in_item_name;   -- Predicate
            exception
                when no_data_found then
                    p_out_label := null;   --'Field label not found';   
            end;

        elsif
            p_in_interactive_grid = 0
            and p_in_source_name is not null
        then 
 
         -- Find (non-interactive grid) Item by Source Name (underlying column name)
            begin
                select
                    region
                    || ' > '
                    || label,
                    display_as_code,
                    lov_named_lov,
                    case
                        when substr(lov_definition, 1, 1) = '.' then
                            null
                        else
                            lov_definition
                    end lov_definition
                into
                    p_out_label,
                    l_field_type,
                    l_lov_named_lov,
                    l_lov_sql
                from
                    apex_application_page_items
                where
                        rownum = 1
                    and page_id = p_in_page_id
                    and application_id = l_app_id
                    and item_source = p_in_source_name;   -- Predicate
            exception
                when no_data_found then
                    p_out_label := null;   --'Field label not found'; 
            end;
        elsif p_in_interactive_grid = 1 then 
 
         -- Find interactive grid Item by Source Name (underlying column name)
            begin
                select
                    col.region_name
                    || ' > '
                    || col.heading,
                    col.item_type,
                    lov.list_of_values_name
                into
                    p_out_label,
                    l_field_type,
                    l_lov_named_lov
                from
                    apex_appl_page_ig_columns col
                    left join apex_application_lovs     lov on lov.application_id = l_app_id
                                                           and lov.lov_id = col.lov_id
                where
                        col.page_id = p_in_page_id
                    and col.application_id = l_app_id
                    and col.source_expression = p_in_source_name  -- Predicate
                    and rownum = 1;   --HLP-10850 (study references page-600)
            exception
                when no_data_found then
                    p_out_label := null;   --'Field label not found'; 
            end;
        end if;
 
      -- DL: Defaults for empty values
        p_out_label := coalesce(p_out_label, p_in_item_name, p_in_source_name, 'Field label not found');
 
 
      -- ======== Step 2: Perform the decode ========
        gom_write_log('INFO: GET_AUDIT_VALUES: l_lov_named_lov:  '
                      || l_lov_named_lov
                      || '   l_field_type: ' || l_field_type);
        if
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_SHUTTLE'
        then
            gom_write_log('INFO: GET_AUDIT_VALUES: INSIDE NATIVE_SHUTTLE');
 
         -- Get decoded value for native shuttle type item
            p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            p_out_decode_value_old := gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_RADIOGROUP'
        then
            gom_write_log('INFO: GET_AUDIT_VALUES: INSIDE NATIVE_RADIOGROUP');
 
         -- Get decoded value for native radiogroup type item
            p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            p_out_decode_value_old := gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_POPUP_LOV'
            and l_multiselect = 'Y'
        then
            gom_write_log('INFO: GET_AUDIT_VALUES: INSIDE NATIVE_POPUP_LOV');
 
         -- Get decoded value for native radiogroup type item
            p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            p_out_decode_value_old := gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_CHECKBOX'
        then
            gom_write_log('INFO: GET_AUDIT_VALUES: INSIDE NATIVE_CHECKBOX');
  
         -- Get decoded value for native checkbox type item
            if nvl(l_lov_named_lov, l_lov_sql) = 'CHECKBOX_NO_DISPLAY_VALUE' then
  
            -- Yes/No default
                if p_in_value = '1' then
                    p_out_decode_value := 'Yes';
                else
                    p_out_decode_value := 'No';
                end if;

                if p_in_value_old = '1' then
                    p_out_decode_value_old := 'Yes';
                else
                    p_out_decode_value_old := 'No';
                end if;

            else
    
            -- Checbox named items?
                p_out_decode_value := gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
                p_out_decode_value_old := gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
            end if;

        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type in ( 'NATIVE_SELECT_LIST', 'NATIVE_POPUP_LOV' )
        then
 
         -- Get decoded value for native select list or popup LOV
            p_out_decode_value := gom_text_from_lov(p_in_value, l_lov_named_lov, null, l_lov_sql);
            p_out_decode_value_old := gom_text_from_lov(p_in_value_old, l_lov_named_lov, null, l_lov_sql);
            gom_write_log('INFO: GET_AUDIT_VALUES: NATIVE_SELECT_LIST: p_out_decode_value: '
                          || p_out_decode_value
                          || ' p_out_decode_value_old: '
                          || p_out_decode_value_old
                          || 'l_lov_sql: ' || l_lov_sql);
  
      -- Yes/No switch 
        elsif
            l_lov_named_lov is null
            and l_lov_sql is null
            and l_field_type in ( 'NATIVE_YES_NO' )
        then
            if p_in_value_old = '1' then
                p_out_decode_value_old := 'Yes';
            else
                p_out_decode_value_old := 'No';
            end if;
        else
            p_out_decode_value := p_in_value;
            p_out_decode_value_old := p_in_value_old;
        end if;
 
      -- DL: Defaults for empty values
        p_out_decode_value := nvl(p_out_decode_value, p_in_value);
        p_out_decode_value_old := nvl(p_out_decode_value_old, p_in_value_old);
        gom_write_log('INFO: GET_AUDIT_VALUES: default: p_out_decode_value: '
                      || p_out_decode_value
                      || ' p_out_decode_value_old: ' || p_out_decode_value_old);
    end get_audit_values;

    procedure gom_audit_char_add (
        p_user_id         varchar2 default null,
        p_audit_timestamp timestamp,
        p_field_label     varchar2,
        p_field_value     varchar2,
        p_master_id       number,
        p_revision        number,
        p_audit_value_old varchar2 default null
    ) is 
   ------------------------------------------------ 
   -- Purpose:            This function writes char-data into the audit log including meta-data
   -- Input/Output:        
   --                     p_user_id: User performing the update 
   --                     p_audit_timestamp: Time of update 
   --                     p_field_label: label of the audited field         
   --                     p_field_value: value of the audited field (new value) 
   --                     p_blob_title: title of audit record 
   --                     p_process_record_id: Process Record ID 
   --                     p_record_version: Process record revision  
   -- Version:            1.0, 2018-12-13 
   -- Changes:            1.0, Created (PSP) 
   --                     2.0, 2020-05-27 HALO 2.2 Updated to show SYSTEM as user if no application user is provided (i.e. for system updates) 
   --                     3.0, 2021-06-27 PSP, Updated to use the same table for all char fields. Obsolete NVL in insert statement removed (for user_id) JIRA HAL-27  
   --                     4.0, 2022-08-01 PSP, Added P_AUDIT_VALUE_OLD value support JIRA HLP-1904 
   ------------------------------------------------  
        field_length number;
    begin
        insert into gom_audit_chars tgt (
            tgt.field_label,
            tgt.field_value,
            tgt.update_time,
            tgt.update_user,
            tgt.process_record_id,
            tgt.record_version,
            tgt.audit_value_old
        ) values ( p_field_label,
                   p_field_value,
                   p_audit_timestamp,
                   nvl(p_user_id, 'SYSTEM'), -- If user is blank, then default to SYSTEM
                   p_master_id,
                   p_revision,
                   p_audit_value_old );

    end gom_audit_char_add;

    function generate_trg_ddl return clob is
        v_trig_name   varchar2(2000 char);
        v_result      clob := '';
        v_all_results clob := '';
    begin
        dbms_output.enable(buffer_size => null);
      
      -- Loop through tables
        for c_tbl in (
            select
                c.owner,
                c.table_name,
                nvl(
                    min(a.page_id),
                    999
                ) page_id
                --LISTAGG(A.PAGE_ID, ',') WITHIN GROUP (ORDER BY A.PAGE_ID) AS PAGE_ID,
                --LISTAGG(C.COLUMN_NAME, ', ') WITHIN GROUP (ORDER BY COLUMN_ID) AS COL_LIST, 
                --LISTAGG('SRC.' || C.COLUMN_NAME, ', ') WITHIN GROUP (ORDER BY COLUMN_ID) AS COL_LIST_SRC, 
                --LISTAGG('SRC2.' || C.COLUMN_NAME, ', ') WITHIN GROUP (ORDER BY COLUMN_ID) AS COL_LIST_SRC2, 
                --LISTAGG('TGT.' || C.COLUMN_NAME, ', ') WITHIN GROUP (ORDER BY COLUMN_ID) AS COL_LIST_TGT 
            from
                all_tab_cols          c
                left join vw_apex_tbl_col_items a on ( ( c.table_name = a.table_name )
                                                       and ( c.column_name = a.item_name )
                                                       and ( a.tbl_col_rn = 1 ) )
            where
                    c.owner = 'HALO'
                and ( c.table_name like 'MIR%'
                      or c.table_name like 'PSR%'
                      or c.table_name like 'SAE%'
                      or c.table_name like 'TREND%'
                      or c.table_name like 'GOM_E2BR3_%' ) 
         --AND    C.DATA_TYPE <> 'CLOB' 
            group by
                c.owner,
                c.table_name
         --HAVING COUNT(1) <= 20 
            order by
                c.owner,
                c.table_name
        ) loop
            v_trig_name := 'TRG_'
                           || c_tbl.table_name
                           || '_AUDIT';
            v_result := '';
            v_result := v_result
                        || '-- HALO'
                        || chr(13)
                        || chr(10); 
         --v_result := v_result || 'SET DEFINE OFF;' || CHR(13) || CHR(10); 
            v_result := v_result
                        || 'CREATE OR REPLACE TRIGGER '
                        || v_trig_name
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'AFTER'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'INSERT OR UPDATE OR DELETE ON '
                        || c_tbl.table_name
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'FOR EACH ROW'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'DECLARE'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_revision     NUMBER;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_decode_value       VARCHAR2(4000 CHAR);'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_decode_value_old   VARCHAR2(4000 CHAR);'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_decode_label       APEX_APPLICATION_PAGE_ITEMS.LABEL%TYPE;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_l_revision_only    NUMBER;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   --v_master_id          NUMBER;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   --v_revision           NUMBER;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   --v_type_id            NUMBER;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   --v_prefix             VARCHAR2(4000 CHAR); '
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'BEGIN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '	IF v(''APP_USER'') IS NOT NULL THEN -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '		SELECT COUNT(1) INTO l_revision_only FROM HALO_AUDIT_REV_ONLY WHERE MASTER_ID = :old.master_id;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '        IF (inserting AND (l_revision_only = 0)) or updating THEN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '		    v_revision := GOM_CURRENT_v_revision(:new.master_id) + 1;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            for c_cols in (
                select
                    c2.owner,
                    c2.table_name,
                    c2.column_name,
                    c2.data_type
                from
                    all_tab_cols c2
                where
                        c2.owner = c_tbl.owner
                    and c2.table_name = c_tbl.table_name
                    and c2.column_name <> c2.table_name || '_ID'    -- Try to exclude PK
                    and c2.data_type not in ( 'CLOB', 'BLOB' )
                    and c2.column_name not in ( 'ID', 'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'CREATED_DATE' )
                order by
                    c2.owner,
                    c2.table_name,
                    c2.column_id
            ) loop
                v_result := v_result
                            || '            IF nvl(:OLD.'
                            || c_cols.column_name
                            || ', '
                            ||
                    case substr(c_cols.data_type, 1, 4)
                        when 'DATE' then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'TIME' then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        else
                            '-1'
                    end
                            || ') <> nvl(:NEW.'
                            || c_cols.column_name
                            || ', '
                            ||
                    case substr(c_cols.data_type, 1, 4)
                        when 'DATE' then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'TIME' then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        else
                            '-1'
                    end
                            || ') THEN '
                            || 'AUDITING.GET_AUDIT_VALUES('
                            || 'p_in_source_name => '''
                            || c_cols.column_name
                            || ''', '
                            || 'p_in_page_id => '
                            || to_char(c_tbl.page_id)
                            || ', '
                            || 'p_in_value => :NEW.'
                            || c_cols.column_name
                            || ', '
                            || 'p_out_decode_value => v_decode_value, '
                            || 'p_out_label => v_decode_label, '
                            || 'p_in_value_old => :OLD.'
                            || c_cols.column_name
                            || ', '
                            || 'p_in_interactive_grid => 0, '
                            || 'p_out_decode_value_old => v_decode_value_old'
                            || '); '
                            || 'AUDITING.GOM_AUDIT_CHAR_ADD('
                            || 'p_User_ID => V(''APP_USER''), '
                            || 'p_Audit_Timestamp => current_timestamp, '
                            || 'p_Field_Label => v_decode_label, '
                            || 'p_Field_Value => v_decode_value, '
                            || 'p_Master_ID => :NEW.master_id, '
                            || 'p_Revision => v_revision, '
                            || 'p_audit_value_old => v_decode_value_old'
                            || '); '
                            || 'END IF;'
                            || chr(13)
                            || chr(10);
            end loop;

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '		ELSIF deleting THEN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   		    v_revision := GOM_CURRENT_v_revision(:old.master_id) + 1;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            for c_cols in (
                select
                    c2.owner,
                    c2.table_name,
                    c2.column_name,
                    c2.data_type
                from
                    all_tab_cols c2
                where
                        c2.owner = c_tbl.owner
                    and c2.table_name = c_tbl.table_name
                    and c2.column_name <> c2.table_name || '_ID'   -- Try to exclude PK
                    and c2.data_type not in ( 'CLOB', 'BLOB' )
                    and c2.column_name not in ( 'ID', 'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'CREATED_DATE' )
                order by
                    c2.owner,
                    c2.table_name,
                    c2.column_id
            ) loop
                v_result := v_result
                            || '            IF :OLD.'
                            || c_cols.column_name
                            || ' IS NOT NULL THEN '
                            || 'AUDITING.get_audit_values('
                            || 'p_source_name => '''
                            || c_cols.column_name
                            || ''', '
                            || 'p_page_id => '
                            || to_char(c_tbl.page_id)
                            || ', '
                            || 'p_value => null, '
                            || 'p_decode_value => v_decode_value, '
                            || 'p_label => v_decode_label, '
                            || 'p_interactive_grid => 0, '
                            || 'p_value_old => :OLD.'
                            || c_cols.column_name
                            || ', '
                            || 'p_decode_value_old => v_decode_value_old'
                            || '); '
                            || 'AUDITING.GOM_AUDIT_CHAR_ADD('
                            || 'p_User_ID => V(''APP_USER''), '
                            || 'p_Audit_Timestamp => current_timestamp, '
                            || 'p_Field_Label => v_decode_label , '
                            || 'p_Field_Value => ''[Deleted]'', '
                            || 'p_Master_ID => :OLD.master_id, '
                            || 'p_Revision => v_revision, '
                            || 'p_audit_value_old => v_decode_value_old'
                            || '); '
                            || 'END IF;'
                            || chr(13)
                            || chr(10);
            end loop;

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '		END IF;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '	END IF;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'END;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '/'
                        || chr(13)
                        || chr(10);

            v_all_results := v_all_results
                             || chr(13)
                             || chr(10)
                             || chr(13)
                             || chr(10)
                             || v_result;
         
         -- Compile it?
         --HALO_DB_UTIL.EXEC_NO_ERR (p_ModuleName => 'Audit Triggers', p_PackageName => NULL, p_Procname => v_trig_name, p_Cmd => v_result);
        end loop;

        return v_all_results;
    end;

    procedure delete_bulk is
    begin
      -- Disable triggers first to avoid any cascades
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_AUDIT_CHARS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_AUDIT_CLOB');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_LV_METADATA_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_LV_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_ORGENTITIES_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_CROSSREF_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_USERGROUPS_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_USERS_IN_GROUPS_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_WF_TASKS_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_WF_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'HALO_AUDIT_REV_ONLY');
        halo_db_util.disable_tbl_triggers(p_table => 'IMPORT_QMSDOCS_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'IMPORT_TRIALS_TEMP_AUDIT');
 
      -- Truncate tables
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_AUDIT_CHARS');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_AUDIT_CLOB');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_LV_METADATA_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_LV_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_ORGENTITIES_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_PROCESS_CHILD_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_PROCESS_CROSSREF_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_PROCESS_MASTER_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_USERGROUPS_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_USERS_IN_GROUPS_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_WF_TASKS_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'GOM_WF_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'HALO_AUDIT_REV_ONLY');
        halo_db_util.truncate_and_analyze(p_tablename => 'IMPORT_QMSDOCS_TEMP_AUDIT');
        halo_db_util.truncate_and_analyze(p_tablename => 'IMPORT_TRIALS_TEMP_AUDIT');
 
      -- Enable triggers
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_AUDIT_CHARS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_AUDIT_CLOB');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_LV_METADATA_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_LV_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_ORGENTITIES_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_CROSSREF_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_USERGROUPS_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_USERS_IN_GROUPS_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_WF_TASKS_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_WF_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'HALO_AUDIT_REV_ONLY');
        halo_db_util.enable_tbl_triggers(p_table => 'IMPORT_QMSDOCS_TEMP_AUDIT');
        halo_db_util.enable_tbl_triggers(p_table => 'IMPORT_TRIALS_TEMP_AUDIT');
    end;

end auditing;
/

