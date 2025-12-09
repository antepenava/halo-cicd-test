-- liquibase formatted sql
-- changeset HALODB:1764325030984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\auditing.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/auditing.sql:null:17dbe9a49a415e6edc38d5066926a35b9866d70a:create

create or replace package body halodb.auditing as
/******************************************************************************
   NAME:       AUDITING
   PURPOSE:    Auditing control and logging.
               Only applies to GUI updates (checks APP_USER)
               Old values are the values prior to being changed.
               New values are the new values set by the user.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   6.0        2024-09-20  PSP              6. HLP-10401: Added Yes/No switch support (GOM_AUDIT_CHAR_ADD)
   5.0        2023-11-21  lomaxd           5. New version in HALODB for ProHalo.  Added GET_CURRENT_REVISION, GET_AUDIT_LABEL, CREATE_AUDIT_TRIGGERS.
   4.0        2023-01-17  PSP              4. HLP-3446: Updated logic for CHECKBOX_NO_DISPLAY_VALUE to make sure it does not fail if chararacter values are configured in CHECKBOX_NO_DISPLAY_VALUE fields.
   3.0        2022-12-13  PSP              3. HLP-2471: Added default user if blank
   2.0        2022-11-27  PSP              2. HLP-2960: Updated popup lov's to allow multi-select
   1.0        2021-08-16  lomaxd           1. Created this package body.
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

   -- *************************************************** MAIN CODE ***************************************************

    procedure set_rev_only (
        p_master_id in number
    ) is
        pragma autonomous_transaction;
    begin
        insert /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ into halo_audit_rev_only ( master_id ) values ( p_master_id );

        commit;
    end set_rev_only;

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
      --l_field_label apex_application_page_items.label%type; 
        l_field_type    apex_application_page_items.display_as_code%type;
        l_lov_named_lov apex_application_page_items.lov_named_lov%type;
        l_lov_sql       varchar2(4000);
        l_multiselect   varchar2(100);
        l_app_id        number := halo.gom_get_common_profile_value('Core config', 'Application Id');
    begin
        log_debug('GET_AUDIT_VALUE',
                  'BEGIN p_in_item_name='
                  || p_in_item_name
                  || ', p_in_page_id='
                  || p_in_page_id
                  || ', p_in_value='
                  || p_in_value
                  || ', p_in_interactive_grid='
                  || to_char(p_in_interactive_grid)
                  || ', p_in_master_id='
                  || to_char(p_in_master_id)
                  || ', p_in_source_name='
                  || p_in_source_name);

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
            p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_RADIOGROUP'
        then
            p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_POPUP_LOV'
            and l_multiselect = 'Y'
        then
            p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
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
                p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            end if;
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type in ( 'NATIVE_SELECT_LIST', 'NATIVE_POPUP_LOV' )
        then
            p_out_decode_value := halo.gom_text_from_lov(p_in_value, l_lov_named_lov, null, l_lov_sql);
        else
            p_out_decode_value := p_in_value;
        end if;

        log_debug('GET_AUDIT_VALUE', 'END p_out_decode_value='
                                     || p_out_decode_value
                                     || ', p_out_label='
                                     || p_out_label);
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
     --l_field_label     APEX_APPLICATION_PAGE_ITEMS.label%type; 
        l_field_type    apex_application_page_items.display_as_code%type;
        l_lov_named_lov apex_application_page_items.lov_named_lov%type;
        l_lov_sql       varchar2(4000 char);
        l_app_id        number := halo.gom_get_common_profile_value('Core config', 'Application Id');
        l_multiselect   varchar2(100);
    begin
        log_debug('GET_AUDIT_VALUES',
                  'BEGIN p_in_item_name='
                  || p_in_item_name
                  || ', p_in_page_id='
                  || p_in_page_id
                  || ', p_in_value='
                  || p_in_value
                  || ', p_in_interactive_grid='
                  || to_char(p_in_interactive_grid)
                  || ', p_in_master_id='
                  || to_char(p_in_master_id)
                  || ', p_in_source_name='
                  || p_in_source_name
                  || ', p_in_value_old='
                  || p_in_value_old);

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
                    and col.source_expression = p_in_source_name;   -- Predicate
            exception
                when no_data_found then
                    p_out_label := null;   --'Field label not found'; 
            end;
        end if;

      -- DL: Defaults for empty values
        p_out_label := coalesce(p_out_label, p_in_item_name, p_in_source_name, 'Field label not found');

      -- ======== Step 2: Perform the decode ========

        if
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_SHUTTLE'
        then

         -- Get decoded value for native shuttle type item
            p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            p_out_decode_value_old := halo.gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_RADIOGROUP'
        then

         -- Get decoded value for native radiogroup type item
            p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            p_out_decode_value_old := halo.gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_POPUP_LOV'
            and l_multiselect = 'Y'
        then

         -- Get decoded value for native radiogroup type item
            p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
            p_out_decode_value_old := halo.gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type = 'NATIVE_CHECKBOX'
        then
  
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
                p_out_decode_value := halo.gom_get_multi_val_lov(p_in_value, l_lov_named_lov, l_lov_sql);
                p_out_decode_value_old := halo.gom_get_multi_val_lov(p_in_value_old, l_lov_named_lov, l_lov_sql);
            end if;
        elsif
            nvl(l_lov_named_lov, l_lov_sql) is not null
            and l_field_type in ( 'NATIVE_SELECT_LIST', 'NATIVE_POPUP_LOV' )
        then
 
         -- Get decoded value for native select list or popup LOV
            p_out_decode_value := halo.gom_text_from_lov(p_in_value, l_lov_named_lov, null, l_lov_sql);
            p_out_decode_value_old := halo.gom_text_from_lov(p_in_value_old, l_lov_named_lov, null, l_lov_sql);
  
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
        log_debug('GET_AUDIT_VALUES', 'END p_out_decode_value='
                                      || p_out_decode_value
                                      || ', p_out_label='
                                      || p_out_label
                                      || ', p_out_decode_value_old='
                                      || p_out_decode_value_old);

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
   --field_length NUMBER;

    begin
        log_debug('GOM_AUDIT_CHAR_ADD',
                  'BEGIN p_user_id='
                  || p_user_id
                  || ', p_audit_timestamp='
                  || to_char(p_audit_timestamp, 'RRRRMMDD HH24:MI:SS')
                  || ', p_field_label='
                  || p_field_label
                  || ', p_field_value='
                  || p_field_value
                  || ', p_master_id='
                  || to_char(p_master_id)
                  || ', p_revision='
                  || to_char(p_revision)
                  || ', p_audit_value_old='
                  || p_audit_value_old);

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
                   nvl(p_user_id, user), -- If user is blank, then default to the DB user (session) 
                   p_master_id,
                   p_revision,
                   p_audit_value_old );

    end gom_audit_char_add;

    procedure get_audit_label (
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
        l_app_id number := halo.gom_get_common_profile_value('Core config', 'Application Id');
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
    end get_audit_label;

    function get_current_revision (
        p_master_id in number
    ) return number is
        v_result number;
    begin
      -- Get the maximum revision
        select /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING */
            max(nvl(gpm.revision, 0))
        into v_result
        from
            gom_process_master gpm
        where
                gpm.master_id = p_master_id
            and gpm.current_revision = 1;

        return v_result;
    exception
        when others then
            raise;
    end get_current_revision;

    procedure do_no_idx is
    begin
        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_AUDIT_CHARS',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_AUDIT_CLOB',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_LV_METADATA_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_LV_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_ORGENTITIES_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_PROCESS_CHILD_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_PROCESS_CROSSREF_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_PROCESS_MASTER_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_WF_TASKS_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

        halo_db_util.drop_tbl_indexes(
            p_tablename    => 'GOM_WF_TEMP_AUDIT',
            p_drop_pk      => true,
            p_raise_errors => false
        );

    exception
        when others then
         -- Log Error
            log_error('DO_NO_IDX',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_no_idx;

    procedure do_idx is
    begin

       -- GOM_AUDIT_CHARS
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_AUDIT_CHARS_PK ON GOM_AUDIT_CHARS T (GOM_AUDIT_CHAR_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_AUDIT_CHARS_ID2 ON GOM_AUDIT_CHARS T (PROCESS_RECORD_ID, RECORD_VERSION)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_AUDIT_CHARS_MASTER_ID ON GOM_AUDIT_CHARS T (PROCESS_RECORD_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_AUDIT_CHAR_UPDATE_TIME ON GOM_AUDIT_CHARS T (UPDATE_TIME)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_AUDIT_CHARS_ENTITY_ID ON GOM_AUDIT_CHARS T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_AUDIT_CHARS');

      -- GOM_AUDIT_CLOB
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_AUDIT_CLOB_PK ON GOM_AUDIT_CLOB T (GOM_AUDIT_CLOB_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_AUDIT_CLOB_ENTITY_ID ON GOM_AUDIT_CLOB T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_AUDIT_CLOB');

      -- GOM_LV_METADATA_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_LV_METADATA_TEMP_AUDIT_PK ON GOM_LV_METADATA_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_LV_METADATA_TEMP_AUDIT_ENTITY_ID ON GOM_LV_METADATA_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_LV_METADATA_TEMP_AUDIT');

      -- GOM_LV_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_LV_TEMP_AUDIT_PK ON GOM_LV_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_LV_TEMP_AUDIT_ENTITY_ID ON GOM_LV_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_LV_TEMP_AUDIT');

      -- GOM_ORGENTITIES_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_ORGENTITIES_TEMP_AUDIT_PK ON GOM_ORGENTITIES_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_ORGENTITIES_TEMP_AUDIT_ORGENTITIES_ID ON GOM_ORGENTITIES_TEMP_AUDIT T (ORGENTITIES_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_ORGENTITIES_TEMP_AUDIT_ENTITY_ID ON GOM_ORGENTITIES_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_ORGENTITIES_TEMP_AUDIT');

      -- GOM_PROCESS_CHILD_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_PK ON GOM_PROCESS_CHILD_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_CHILD_ID ON GOM_PROCESS_CHILD_TEMP_AUDIT T (CHILD_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_ENTITY_ID ON GOM_PROCESS_CHILD_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_PROCESS_CHILD_TEMP_AUDIT');

      -- GOM_PROCESS_CROSSREF_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_PROCESS_CROSSREF_TEMP_AUDIT_PK ON GOM_PROCESS_CROSSREF_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_CROSSREF_TEMP_AUDIT_MASTER_ID ON GOM_PROCESS_CROSSREF_TEMP_AUDIT T (MASTER_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_CROSSREF_TEMP_AUDIT_ENTITY_ID ON GOM_PROCESS_CROSSREF_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_PROCESS_CROSSREF_TEMP_AUDIT');

      -- GOM_PROCESS_MASTER_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_PROCESS_MASTER_TEMP_AUDIT_PK ON GOM_PROCESS_MASTER_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_MASTER_TEMP_AUD_ID ON GOM_PROCESS_MASTER_TEMP_AUDIT T (MASTER_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_MASTER_TEMP_AUDIT_ENTITY_ID ON GOM_PROCESS_MASTER_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_PROCESS_MASTER_TEMP_AUDIT');

      -- GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT_PK ON GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT_GXP_MASTER_ID ON GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT T (GXP_MASTER_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT_ENTITY_ID ON GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT');

      -- GOM_WF_TASKS_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_WF_TASKS_TEMP_AUDIT_PK ON GOM_WF_TASKS_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_WF_TASKS_TEMP_AUDIT_ENTITY_ID ON GOM_WF_TASKS_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_WF_TASKS_TEMP_AUDIT');

      -- GOM_WF_TEMP_AUDIT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ UNIQUE INDEX IDX_GOM_WF_TEMP_AUDIT_PK ON GOM_WF_TEMP_AUDIT T (AUDIT_SEQ, OLD_NEW)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(T) */ INDEX IDX_GOM_WF_TEMP_AUDIT_ENTITY_ID ON GOM_WF_TEMP_AUDIT T (ENTITY_ID)'
        );

        halo_db_util.analyze_table('GOM_WF_TEMP_AUDIT');
    exception
        when others then
         -- Log Error
            log_error('DO_IDX',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx;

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
    end delete_bulk;

end auditing;
/

