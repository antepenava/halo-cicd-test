-- liquibase formatted sql
-- changeset HALO:1764246470393 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_data_load.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_data_load.sql:null:a5bf2ca9cd19d26524e387cb13fa2cb8af5f001c:create

create or replace procedure halo.gom_data_load (
    p_file_chooser      in varchar2,
    p_workflow_id       in number,
    p_collection        in varchar2,
    p_collection_header in varchar2,
    p_status_updated    out number,
    p_status_inserted   out number,
    p_status_ignored    out number,
    p_status_nullified  out number,
    p_status            out varchar2,
    p_deleteobsolete    in number default 0,
    p_orgentity_filter  in number default null,
    p_complete_workflow in number default 0,
    p_template          in varchar2,
    p_split             in varchar2
) is
   ------------------------------------------------
   -- Purpose:            Loads data from an Excel-file into HALO
   -- Input/Output:       p_file_chooser: Name of the Excel-document
   --                     p_workflow_id: Target workflow to load data into
   --                     p_collection: Data collection to load
   --                     p_collection_header: Headers of the data collection (same columns as in p_collection)
   --                     p_deleteObsolete: 1 to delete existing, obsolete records(not ind data collection)
   --                     p_status_updated: Returns the number of updated records
   --                     p_status_inserted: Returns the number of inserted records
   --                     p_status_ignored: Returns the number of ignored records (records where multiple matches for existing records is found
   --                     p_status_nullified: Number of nullified, existing records in HALO
   --                     p_status: The result of the dataload - including any errors
   --                     p_template: Name of the mapping template to use
   --
   -- Changes:            1.0, 2019-11-24 Created (PSP)  [HALO Patch 2.1.1 / CSSERVICE-21896]
   --                     2.0, 2020-02-04 PSP, Updated to exit on error (instead of cummulating errors in data, the loader will exit on first error and display the error to the end user)
   --                     3.0, 2020-02-08, PSP, Added audit log call after inserting or updating records (moved from Page 122 to this function)
   --                     4.0, 2020-02-24, PSP, Updated to support gom_orgentities child forms. Added reconciliation features (complete workflow and organizational entity details) (HALO 2.2)
   --                     5.0, 2020-11-17, PSP, Added option to delete all records before upload (records in same workflow)
   --                     6.0, 2021-04-18, PSP, Updated to support CLOB data in child forms. Error handling improved to clearly show the location of errors to the end user (missing code list values, types, organization, date formats)
   --                     7.0, 2021-10-10, PSP, Performance optimizations and addition of org. logic (only pull organization once - then use the same for subsequent calls)
   --                     8.0, 2022-10-12, PSP, Updated logic for organizational data (page 128) https://insife.atlassian.net/browse/HLP-2483
   --                     9.0, 2022-10-29, PSP, Updated parent linking to add a link in the new cross table (keeping the old child-parent link for compatiblity) https://insife.atlassian.net/browse/HLP-2329
   --                    10.0, 2022-11-25,  JD, Bug fix for issue https://insife.atlassian.net/browse/HLP-2920. Added check if PARENT value is not null before trying to create record link.
   --                    11.0, 2025-05-19,  JD, HLP-13171 Re-introducing mapping ID column GOM_DL_PAGE_IMP_ID (former ID)
   ------------------------------------------------
    cursor deletionscope is
    select
        master_id,
        master_title
    from
        gom_process_master
    where
            nvl(master_deactivated, 0) = 0
        and master_wf_id = p_workflow_id
        and current_revision = 1
        and master_orgentity_id in (
            select
                orgentity_id
            from
                view_orgentities_all
            where
                upper(orgentity) in (
                    select
                        upper(gom_dl_map_target_field_value)
                    from
                        gom_data_load_templates
                    where
                            gom_dl_map_target_item_name = '[ORGANIZATION]'
                        and gom_dl_map_name = p_template
                )
        )
        and master_id not in (
            select
                gm.master_id
            from
                     gom_process_master gm
                join gom_data_loader_staging ac on ac.loadid = p_collection
                                                   and gm.current_revision = 1
                                                   and nvl(gm.master_deactivated, 0) = 0
                                                   and gm.master_wf_id = p_workflow_id
                                                   and ( gm.master_url = ac.c033
                                                                         || ac.c034
                                                                         || ac.c035 )
                                                   and ( gm.master_title = ac.c006 )
        )
    for update;

    cursor deletionscopeall is
    select
        master_id
    from
        gom_process_master
    where
            nvl(master_deactivated, 0) = 0
        and master_wf_id = p_workflow_id
        and current_revision = 1
        and master_orgentity_id in (
            select
                orgentity_id
            from
                view_orgentities_all
            where
                upper(orgentity) in (
                    select
                        upper(gom_dl_map_target_field_value)
                    from
                        gom_data_load_templates
                    where
                            gom_dl_map_target_item_name = '[ORGANIZATION]'
                        and gom_dl_map_name = p_template
                )
        )
    for update;

    cursor sourcedata is
    select
        c001                           line#,
        c002                           as "Organization",
        c003                           as "Product",
        c004                           as "Territory",
        c005                           as "Study",
        substr(c006, 1, 255)           as "Title",
        c007                           as "Type",
        c008                           as "Parent",
        c009                           as "Parent workflow",
        c010                           as "Due Date",
               -- Child form elements
        c011                           c011,
        c012                           c012,
        c013                           c013,
        c014                           c014,
        c015                           c015,
        c016                           c016,
        c017                           c017,
        c018                           c018,
        c019                           c019,
        c020                           c020,
        c021                           c021,
        c022                           c022,
        c023                           c023,
        c024                           c024,
        c025                           c025,
        c026                           c026,
        c027                           c027,
        c028                           c028,
        c029                           c029,
        c030                           c030,
        c031                           action,
        c033                           as "Unique ID 1",
        c034                           as "Unique ID 2",
        c035                           as "Unique ID 3",
        dbms_lob.substr(c036, 60, 1)   as "Source ID",
        dbms_lob.substr(c037, 60, 1)   as "Parent Source ID",
        dbms_lob.substr(c038, 4000, 1) as "Description"
    from
        gom_data_loader_staging
    where
        loadid = p_collection
    order by
        c001;

    cursor sourcedatafinal is
    select
        c001                           line#,
        c002                           as "Organization",
        c003                           as "Product",
        c004                           as "Territory",
        c005                           as "Study",
        substr(c006, 1, 255)           as "Title",
        c007                           as "Type",
        c008                           as "Parent",
        c009                           as "Parent workflow",
        c010                           as "Due Date",
               -- Child form elements
        c011                           c011,
        c012                           c012,
        c013                           c013,
        c014                           c014,
        c015                           c015,
        c016                           c016,
        c017                           c017,
        c018                           c018,
        c019                           c019,
        c020                           c020,
        c021                           c021,
        c022                           c022,
        c023                           c023,
        c024                           c024,
        c025                           c025,
        c026                           c026,
        c027                           c027,
        c028                           c028,
        c029                           c029,
        c030                           c030,
        action,
        c033                           as "Unique ID 1",
        c034                           as "Unique ID 2",
        c035                           as "Unique ID 3",
        dbms_lob.substr(c036, 60, 1)   as "Source ID",
        dbms_lob.substr(c037, 60, 1)   as "Parent Source ID",
        dbms_lob.substr(c038, 4000, 1) as "Description"
    from
        gom_data_loader_staging_final
    where
        loadid = p_collection
    order by
        line# asc;

    l_master_id                 number;
    l_approved_revision         number;
    l_new_revision              number;
    l_duedate                   date;
    l_coreprocess               number;
    l_newrecord                 number;
    l_orgentity_id              number;
    l_type_id                   number;
    l_child_target_field1       varchar2(255);
    l_child_target_field2       varchar2(255);
    l_child_target_field3       varchar2(255);
    l_child_target_field4       varchar2(255);
    l_child_target_field5       varchar2(255);
    l_child_target_field6       varchar2(255);
    l_child_target_field7       varchar2(255);
    l_child_target_field8       varchar2(255);
    l_child_target_field9       varchar2(255);
    l_child_target_field10      varchar2(255);
    l_child_target_field11      varchar2(255);
    l_child_target_field12      varchar2(255);
    l_child_target_field13      varchar2(255);
    l_child_target_field14      varchar2(255);
    l_child_target_field15      varchar2(255);
    l_child_target_field16      varchar2(255);
    l_child_target_field17      varchar2(255);
    l_child_target_field18      varchar2(255);
    l_child_target_field19      varchar2(255);
    l_child_target_field20      varchar2(255);
    p_child_header1             varchar2(255);
    p_child_header2             varchar2(255);
    p_child_header3             varchar2(255);
    p_child_header4             varchar2(255);
    p_child_header5             varchar2(255);
    p_child_header6             varchar2(255);
    p_child_header7             varchar2(255);
    p_child_header8             varchar2(255);
    p_child_header9             varchar2(255);
    p_child_header10            varchar2(255);
    p_child_header11            varchar2(255);
    p_child_header12            varchar2(255);
    p_child_header13            varchar2(255);
    p_child_header14            varchar2(255);
    p_child_header15            varchar2(255);
    p_child_header16            varchar2(255);
    p_child_header17            varchar2(255);
    p_child_header18            varchar2(255);
    p_child_header19            varchar2(255);
    p_child_header20            varchar2(255);
    p_child_lovsql1             varchar2(4000);
    p_child_lovsql2             varchar2(4000);
    p_child_lovsql3             varchar2(4000);
    p_child_lovsql4             varchar2(4000);
    p_child_lovsql5             varchar2(4000);
    p_child_lovsql6             varchar2(4000);
    p_child_lovsql7             varchar2(4000);
    p_child_lovsql8             varchar2(4000);
    p_child_lovsql9             varchar2(4000);
    p_child_lovsql10            varchar2(4000);
    p_child_lovsql11            varchar2(4000);
    p_child_lovsql12            varchar2(4000);
    p_child_lovsql13            varchar2(4000);
    p_child_lovsql14            varchar2(4000);
    p_child_lovsql15            varchar2(4000);
    p_child_lovsql16            varchar2(4000);
    p_child_lovsql17            varchar2(4000);
    p_child_lovsql18            varchar2(4000);
    p_child_lovsql19            varchar2(4000);
    p_child_lovsql20            varchar2(4000);
    l_child_target_field_type1  varchar2(255);
    l_child_target_field_type2  varchar2(255);
    l_child_target_field_type3  varchar2(255);
    l_child_target_field_type4  varchar2(255);
    l_child_target_field_type5  varchar2(255);
    l_child_target_field_type6  varchar2(255);
    l_child_target_field_type7  varchar2(255);
    l_child_target_field_type8  varchar2(255);
    l_child_target_field_type9  varchar2(255);
    l_child_target_field_type10 varchar2(255);
    l_child_target_field_type11 varchar2(255);
    l_child_target_field_type12 varchar2(255);
    l_child_target_field_type13 varchar2(255);
    l_child_target_field_type14 varchar2(255);
    l_child_target_field_type15 varchar2(255);
    l_child_target_field_type16 varchar2(255);
    l_child_target_field_type17 varchar2(255);
    l_child_target_field_type18 varchar2(255);
    l_child_target_field_type19 varchar2(255);
    l_child_target_field_type20 varchar2(255);
    l_child_target_value1       varchar2(32000);
    l_child_target_value2       varchar2(32000);
    l_child_target_value3       varchar2(32000);
    l_child_target_value4       varchar2(32000);
    l_child_target_value5       varchar2(32000);
    l_child_target_value6       varchar2(32000);
    l_child_target_value7       varchar2(32000);
    l_child_target_value8       varchar2(32000);
    l_child_target_value9       varchar2(32000);
    l_child_target_value10      varchar2(32000);
    l_child_target_value11      varchar2(32000);
    l_child_target_value12      varchar2(32000);
    l_child_target_value13      varchar2(32000);
    l_child_target_value14      varchar2(32000);
    l_child_target_value15      varchar2(32000);
    l_child_target_value16      varchar2(32000);
    l_child_target_value17      varchar2(32000);
    l_child_target_value18      varchar2(32000);
    l_child_target_value19      varchar2(32000);
    l_child_target_value20      varchar2(32000);
    l_page_id                   number;
    l_err                       varchar2(32767);
    l_status                    varchar2(32767);
    l_status_updated            number;
    l_status_inserted           number;
    l_status_ignored            number;
    l_status_nullified          number;
    l_child_query               varchar2(32000);
    l_parent_id                 number;
    l_parent_wf_id              number;
    l_line_no                   varchar2(10);
    l_child_parameter_prefix    varchar2(5) := 'P_';                                                                 -- Used to prefix for child forms parameters when calling child create procedures
    l_child_operator            varchar2(2) := '=>';
    l_multi_list                apex_t_varchar2;
    l_territory_id              view_territories_incl_alt.territory_id%type;
    l_product_id                view_products.product_id%type;
    l_study_id                  view_studies.study_id%type;
begin
    gom_write_log('INFO: DATA_LOAD running for workflow '
                  || p_workflow_id
                  || ' and template '
                  || p_template
                  || '. Deletion flag: ' || p_deleteobsolete);

   -- Get core process
    begin
        select
            wf_coreprocess
        into l_coreprocess
        from
            gom_wf
        where
            wf_id = p_workflow_id;

    exception
        when others then
            p_status := p_status || 'Failed to get Core process information. Please check that a valid Workflow is selected (we could not find a core process link for the provided workflow ID).'
            ;
            return;
    end;

    update gom_data_load_history
    set
        status = '[5/12] Starting data load process..'
    where
        loadid = p_collection;

    commit;

   -- Get page ID
    begin
        select distinct
            gom_dl_map_target_page
        into l_page_id
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template
            and gom_dl_map_target_page is not null;

    exception
        when no_data_found then
            null;                                                                                                                                                          -- No child page items available
    end;

    if l_page_id is not null then
      -- Get headers

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header1
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 1;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header2
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 2;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header3
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 3;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header4
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 4;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header5
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 5;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header6
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 6;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header7
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 7;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header8
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 8;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header9
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 9;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header10
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 10;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header11
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 11;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header12
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 12;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header13
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 13;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header14
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 14;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header15
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 15;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header16
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 16;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header17
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 17;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header18
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 18;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header19
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 19;

        exception
            when no_data_found then
                null;
        end;

        begin
            select
                gom_dl_map_target_item_name
            into p_child_header20
            from
                gom_data_load_templates
            where
                    gom_dl_map_name = p_template
                and gom_dl_map_target_page is not null
                and gom_dl_page_imp_id = 20;

        exception
            when no_data_found then
                null;
        end;

    end if;

    update gom_data_load_history
    set
        status = '[6/12] Removing obsolete records in HALO..'
    where
        loadid = p_collection;

    commit;
    p_status_inserted := 0;
    p_status_updated := 0;
    p_status_ignored := 0;
    p_status_nullified := 0;
    p_status := '';

   ------------------------------------------
   -- Delete records which are obsolete
   ------------------------------------------
    if p_deleteobsolete = 1 then
        for rec in deletionscope loop
         -- Delete records not in the data load set (if deletion of obsolete records is true)
         -- Update task notes with reason and mark record as deactivated
            update gom_process_master
            set
                master_notes = master_notes
                               || chr(13)
                               || current_date
                               || ' '
                               || v('APP_USER')
                               || ': '
                               || chr(13)
                               || 'Deleted due to automatic data load.'
                               || chr(13),
                master_deactivated = 1
            where
                    master_id = rec.master_id
                and current_revision = 1;

         -- Close workflow automatically
         -- GOM_WF_INSTANCE_ALLCOMPLETE(GOM_WF_CURRENT_TASK_INST_ID(rec.master_id), CURRENT_DATE, CURRENT_DATE);

         -- Count
            p_status_nullified := p_status_nullified + 1;
      /*   if mod(p_status_nullified, 100) = 0 then
         begin
           UPDATE GOM_DATA_LOAD_HISTORY
                 SET
                 STATUS = 'DELETED ' || p_status_nullified || ' RECORDS'
                 WHERE "LOADID" = p_collection;
                 commit;
           end;
         end if;
      */
        end loop;
    end if;

   ------------------------------------------
   -- Delete all records in target workflow
   ------------------------------------------
    if p_deleteobsolete = 2 then
        for rec in deletionscopeall loop
         -- Update task notes with reason and mark record as deactivated
            update gom_process_master
            set
                master_notes = master_notes
                               || chr(13)
                               || current_date
                               || ' '
                               || v('APP_USER')
                               || ': '
                               || chr(13)
                               || 'Deleted due to automatic data load.'
                               || chr(13),
                master_deactivated = 1
            where
                    master_id = rec.master_id
                and current_revision = 1;

         -- Close workflow automatically
         -- GOM_WF_INSTANCE_ALLCOMPLETE(GOM_WF_CURRENT_TASK_INST_ID(rec.master_id), CURRENT_DATE, CURRENT_DATE);

         -- Count
            p_status_nullified := p_status_nullified + 1;
      /*
        if mod(p_status_nullified, 100) = 0 then
            begin
               UPDATE GOM_DATA_LOAD_HISTORY
                  SET
                  STATUS = 'DELETED ' || p_status_nullified || ' RECORDS'
                  WHERE "LOADID" = p_collection;
                  commit;
            end;
        end if;
      */
        end loop;
    end if;

    update gom_data_load_history
    set
        status = '[7/12] Getting HALO code lists..'
    where
        loadid = p_collection;

    commit;
    if l_page_id is not null then
      -- Get field info
        begin
            if p_child_header1 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field1,
                    l_child_target_field_type1
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header1)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header1
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header2 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field2,
                    l_child_target_field_type2
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header2)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;

        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header2
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header3 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field3,
                    l_child_target_field_type3
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header3)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header3
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header4 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field4,
                    l_child_target_field_type4
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header4)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header4
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header5 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field5,
                    l_child_target_field_type5
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header5)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header5
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header6 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field6,
                    l_child_target_field_type6
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header6)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header6
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header7 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field7,
                    l_child_target_field_type7
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header7)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header7
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header8 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field8,
                    l_child_target_field_type8
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header8)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header8
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header9 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field9,
                    l_child_target_field_type9
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header9)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header9
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header10 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field10,
                    l_child_target_field_type10
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header10)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header10
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header11 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field11,
                    l_child_target_field_type11
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header11)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header11
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header12 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field12,
                    l_child_target_field_type12
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header12)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header12
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header13 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field13,
                    l_child_target_field_type13
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header13)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header13
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header14 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field14,
                    l_child_target_field_type14
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header14)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header14
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header15 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field15,
                    l_child_target_field_type15
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header15)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header15
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header16 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field16,
                    l_child_target_field_type16
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header16)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header16
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header17 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field17,
                    l_child_target_field_type17
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header17)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header17
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header18 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field18,
                    l_child_target_field_type18
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header18)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header18
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header19 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field19,
                    l_child_target_field_type19
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header19)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header19
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

        begin
            if p_child_header20 is not null then
                select
                    item_source,
                    display_as
                into
                    l_child_target_field20,
                    l_child_target_field_type20
                from
                    apex_application_page_items
                where
                        upper(item_name) = upper(p_child_header20)
                    and page_id = l_page_id
                    and application_id = v('APP_ID');

            end if;
        exception
            when no_data_found then
                raise_application_error(-20001, 'Data Loader (get value): We could not find the target field for item '
                                                || p_child_header20
                                                || '. Please check the headers in your Excel load file - and check that you have selected the correct target workflow and child page.'
                                                );
        end;

    end if;

   -- Get decode SQLs
    p_child_lovsql1 := get_lov_sql(p_child_header1);
    p_child_lovsql2 := get_lov_sql(p_child_header2);
    p_child_lovsql3 := get_lov_sql(p_child_header3);
    p_child_lovsql4 := get_lov_sql(p_child_header4);
    p_child_lovsql5 := get_lov_sql(p_child_header5);
    p_child_lovsql6 := get_lov_sql(p_child_header6);
    p_child_lovsql7 := get_lov_sql(p_child_header7);
    p_child_lovsql8 := get_lov_sql(p_child_header8);
    p_child_lovsql9 := get_lov_sql(p_child_header9);
    p_child_lovsql10 := get_lov_sql(p_child_header10);
    p_child_lovsql11 := get_lov_sql(p_child_header11);
    p_child_lovsql12 := get_lov_sql(p_child_header12);
    p_child_lovsql13 := get_lov_sql(p_child_header13);
    p_child_lovsql14 := get_lov_sql(p_child_header14);
    p_child_lovsql15 := get_lov_sql(p_child_header15);
    p_child_lovsql16 := get_lov_sql(p_child_header16);
    p_child_lovsql17 := get_lov_sql(p_child_header17);
    p_child_lovsql18 := get_lov_sql(p_child_header18);
    p_child_lovsql19 := get_lov_sql(p_child_header19);
    p_child_lovsql20 := get_lov_sql(p_child_header20);
    update gom_data_load_history
    set
        status = ''
    where
        loadid = p_collection;

    commit;

   -- Translate text values into HALO codes
    l_line_no := 0;
    update gom_data_load_history
    set
        status = '[8/12] Converting code list values..'
    where
        loadid = p_collection;

    commit;
    for rec in sourcedata loop
        l_line_no := rec.line#;

      /*
      if mod(rec."LINE#", 100) = 0 then
          begin
            UPDATE GOM_DATA_LOAD_HISTORY
                  SET
                  STATUS = 'Data converted for line ' || rec."LINE#"
                  WHERE "LOADID" = p_collection;
                  commit;
            end;
      end if;
      */
        l_child_target_value1 := null;
        l_child_target_value2 := null;
        l_child_target_value3 := null;
        l_child_target_value4 := null;
        l_child_target_value5 := null;
        l_child_target_value6 := null;
        l_child_target_value7 := null;
        l_child_target_value8 := null;
        l_child_target_value9 := null;
        l_child_target_value10 := null;
        l_child_target_value11 := null;
        l_child_target_value12 := null;
        l_child_target_value13 := null;
        l_child_target_value14 := null;
        l_child_target_value15 := null;
        l_child_target_value16 := null;
        l_child_target_value17 := null;
        l_child_target_value18 := null;
        l_child_target_value19 := null;
        l_child_target_value20 := null;
        l_err := 'Target value fields reset. Page ID: ' || l_page_id;
        if l_page_id is not null then
            l_err := 'Check that Page ID is provided';
            l_err := 'Getting value for field ' || l_child_target_field1;
            if
                rec.c011 is not null
                and p_child_header1 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type1,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header1,
                    p_value             => rec.c011,
                    p_decode_value      => l_child_target_value1,
                    p_target_field      => l_child_target_field1,
                    p_lov_query         => p_child_lovsql1,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field2;
            if
                rec.c012 is not null
                and p_child_header2 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type2,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header2,
                    p_value             => rec.c012,
                    p_decode_value      => l_child_target_value2,
                    p_target_field      => l_child_target_field2,
                    p_lov_query         => p_child_lovsql2,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field3;
            if
                rec.c013 is not null
                and p_child_header3 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type3,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header3,
                    p_value             => rec.c013,
                    p_decode_value      => l_child_target_value3,
                    p_target_field      => l_child_target_field3,
                    p_lov_query         => p_child_lovsql3,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field4;
            if
                rec.c014 is not null
                and p_child_header4 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type4,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header4,
                    p_value             => rec.c014,
                    p_decode_value      => l_child_target_value4,
                    p_target_field      => l_child_target_field4,
                    p_lov_query         => p_child_lovsql4,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field5;
            if
                rec.c015 is not null
                and p_child_header5 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type5,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header5,
                    p_value             => rec.c015,
                    p_decode_value      => l_child_target_value5,
                    p_target_field      => l_child_target_field5,
                    p_lov_query         => p_child_lovsql5,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field6;
            if
                rec.c016 is not null
                and p_child_header6 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type6,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header6,
                    p_value             => rec.c016,
                    p_decode_value      => l_child_target_value6,
                    p_target_field      => l_child_target_field6,
                    p_lov_query         => p_child_lovsql6,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field7;
            if
                rec.c017 is not null
                and p_child_header7 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type7,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header7,
                    p_value             => rec.c017,
                    p_decode_value      => l_child_target_value7,
                    p_target_field      => l_child_target_field7,
                    p_lov_query         => p_child_lovsql7,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field8;
            if
                rec.c018 is not null
                and p_child_header8 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type8,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header8,
                    p_value             => rec.c018,
                    p_decode_value      => l_child_target_value8,
                    p_target_field      => l_child_target_field8,
                    p_lov_query         => p_child_lovsql8,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field9;
            if
                rec.c019 is not null
                and p_child_header9 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type9,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header9,
                    p_value             => rec.c019,
                    p_decode_value      => l_child_target_value9,
                    p_target_field      => l_child_target_field9,
                    p_lov_query         => p_child_lovsql9,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field10;
            if
                rec.c020 is not null
                and p_child_header10 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type10,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header10,
                    p_value             => rec.c020,
                    p_decode_value      => l_child_target_value10,
                    p_target_field      => l_child_target_field10,
                    p_lov_query         => p_child_lovsql10,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field11;
            if
                rec.c021 is not null
                and p_child_header11 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type11,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header11,
                    p_value             => rec.c021,
                    p_decode_value      => l_child_target_value11,
                    p_target_field      => l_child_target_field11,
                    p_lov_query         => p_child_lovsql11,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field12;
            if
                rec.c022 is not null
                and p_child_header12 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type12,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header12,
                    p_value             => rec.c022,
                    p_decode_value      => l_child_target_value12,
                    p_target_field      => l_child_target_field12,
                    p_lov_query         => p_child_lovsql12,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field13;
            if
                rec.c023 is not null
                and p_child_header13 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type13,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header13,
                    p_value             => rec.c023,
                    p_decode_value      => l_child_target_value13,
                    p_target_field      => l_child_target_field13,
                    p_lov_query         => p_child_lovsql13,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field14;
            if
                rec.c024 is not null
                and p_child_header14 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type14,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header14,
                    p_value             => rec.c024,
                    p_decode_value      => l_child_target_value14,
                    p_target_field      => l_child_target_field14,
                    p_lov_query         => p_child_lovsql14,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field15;
            if
                rec.c025 is not null
                and p_child_header15 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type15,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header15,
                    p_value             => rec.c025,
                    p_decode_value      => l_child_target_value15,
                    p_target_field      => l_child_target_field15,
                    p_lov_query         => p_child_lovsql15,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field16;
            if
                rec.c026 is not null
                and p_child_header16 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type16,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header16,
                    p_value             => rec.c026,
                    p_decode_value      => l_child_target_value16,
                    p_target_field      => l_child_target_field16,
                    p_lov_query         => p_child_lovsql16,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field17;
            if
                rec.c027 is not null
                and p_child_header17 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type17,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header17,
                    p_value             => rec.c027,
                    p_decode_value      => l_child_target_value17,
                    p_target_field      => l_child_target_field17,
                    p_lov_query         => p_child_lovsql17,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field18;
            if
                rec.c028 is not null
                and p_child_header18 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type18,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header18,
                    p_value             => rec.c028,
                    p_decode_value      => l_child_target_value18,
                    p_target_field      => l_child_target_field18,
                    p_lov_query         => p_child_lovsql18,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field19;
            if
                rec.c029 is not null
                and p_child_header19 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type19,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header19,
                    p_value             => rec.c029,
                    p_decode_value      => l_child_target_value19,
                    p_target_field      => l_child_target_field19,
                    p_lov_query         => p_child_lovsql19,
                    p_split_on_char     => p_split
                );
            end if;

            l_err := 'Getting value for field ' || l_child_target_field20;
            if
                rec.c030 is not null
                and p_child_header20 is not null
            then
                data_load_get_value(
                    p_target_field_type => l_child_target_field_type20,
                    p_page_id           => l_page_id,
                    p_header_name       => p_child_header20,
                    p_value             => rec.c030,
                    p_decode_value      => l_child_target_value20,
                    p_target_field      => l_child_target_field20,
                    p_lov_query         => p_child_lovsql20,
                    p_split_on_char     => p_split
                );
            end if;

        end if;

        l_parent_id := null;

      -- Get parent record (via [PARENT])
        if rec."Parent" is not null then
            begin
                select
                    wf_id
                into l_parent_wf_id
                from
                    gom_wf
                where
                    wf_id = to_number(rec."Parent workflow");

                select
                    master_id
                into l_parent_id
                from
                    gom_process_master
                where
                        upper(master_title) = upper(rec."Parent")
                    and master_wf_id = l_parent_wf_id
                    and current_revision = 1
                    and nvl(master_deactivated, 0) = 0;

            exception
                when others then
                    p_status := p_status
                                || 'Failed to find parent: '
                                || rec."Parent"
                                || '. ';
                    l_parent_id := null;
            end;
        end if;

      -- Get parent record (via [PARENT_SOURCE_ID]) - when parent record has not been assigned yet
        if
            rec."Parent Source ID" is not null
            and l_parent_id is null
        then
            begin
                select
                    wf_id
                into l_parent_wf_id
                from
                    gom_wf
                where
                    wf_id = to_number(rec."Parent workflow");

                select
                    master_id
                into l_parent_id
                from
                    gom_process_master
                where
                        upper(source_system_ref) = upper(rec."Parent Source ID")
                    and master_wf_id = l_parent_wf_id
                    and current_revision = 1
                    and nvl(master_deactivated, 0) = 0;

            exception
                when others then
                    p_status := p_status
                                || 'Failed to find parent: '
                                || rec."Parent Source ID"
                                || '. ';
                    l_parent_id := null;
            end;
        end if;

        insert into gom_data_loader_staging_final (
            id,
            loadid,
            c001,
            c002,
            c003,
            c004,
            c005,
            c006,
            c007,
            c008,
            c009,
            c010,
            c011,
            c012,
            c013,
            c014,
            c015,
            c016,
            c017,
            c018,
            c019,
            c020,
            c021,
            c022,
            c023,
            c024,
            c025,
            c026,
            c027,
            c028,
            c029,
            c030,
            c033,
            c034,
            c035,
            c036,
            c037,
            c038,
            action
        ) values ( gom_data_loader_staging_id_seq.nextval,
                   p_collection,
                   rec.line#,
                   rec."Organization",
                   rec."Product",
                   rec."Territory",
                   rec."Study",
                   rec."Title",
                   rec."Type",
                   l_parent_id,
                   l_parent_wf_id,
                   rec."Due Date",
                   l_child_target_value1,                                                                                                                                       -- Decode child elements
                   l_child_target_value2,
                   l_child_target_value3,
                   l_child_target_value4,
                   l_child_target_value5,
                   l_child_target_value6,
                   l_child_target_value7,
                   l_child_target_value8,
                   l_child_target_value9,
                   l_child_target_value10,
                   l_child_target_value11,
                   l_child_target_value12,
                   l_child_target_value13,
                   l_child_target_value14,
                   l_child_target_value15,
                   l_child_target_value16,
                   l_child_target_value17,
                   l_child_target_value18,
                   l_child_target_value19,
                   l_child_target_value20,
                   rec."Unique ID 1",
                   rec."Unique ID 2",
                   rec."Unique ID 3",
                   rec."Source ID",
                   rec."Parent Source ID",
                   rec."Description",
                   rec.action );

    end loop;

    update gom_data_load_history
    set
        status = '[9/12] Cleaning up..'
    where
        loadid = p_collection;

    commit;

   -- Cleanup temp tables
    delete from gom_data_loader_staging
    where
        loadid = p_collection;

    update gom_data_load_history
    set
        status = '[11/12] Loading data.. This may take a while as we are converting your Excel data into the format used by HALO..'
    where
        loadid = p_collection;

    commit;

   --- Load data
    for rec in sourcedatafinal loop
        l_err := ' [Start loading data]';
        l_line_no := rec.line#;

      /*
      -- COMMIT for each 100 rows
      if mod(l_line_no, 100) = 0 then commit; end if;
      */
        l_child_query := null;
        l_parent_id := null;
        l_parent_wf_id := null;
        l_type_id := null;
        l_err := ' [Get organization data]';

      -- Get organization
        if l_orgentity_id is null then
            begin
                if length(rec."Organization") > 0 then
                    select
                        orgentity_id
                    into l_orgentity_id
                    from
                        view_orgentities_all
                    where
                        upper(orgentity) = upper(rec."Organization");

                end if;

            exception
                when others then
                    raise_application_error(-20000, 'The following ORGANIZATION was not found in HALO. Please add the organization, and then re-attempt to load the list: ' || rec."Organization"
                    );
            end;
        end if;

        l_err := ' [Get type]';

      -- Get type
        begin
            if length(rec."Type") > 0 then
                select
                    lv_numval1
                into l_type_id
                from
                    gom_lv
                where
                        lv_refid = 10
                    and upper(lv_charval1) = upper(rec."Type")
                    and lv_numval2 = p_workflow_id;

            end if;
        exception
            when others then
                raise_application_error(-20000, 'The following TYPE was not found in HALO. Please add the type, and then re-attempt to load the list: ' || rec."Type"
                );
        end;

      -- Create child record target data structure

        l_err := ' [Create child data structure]';
        if l_page_id is not null then
            if l_page_id = 128 then
                l_child_parameter_prefix := null;                                                                                                                -- Special logic for non-child form pages
                l_child_operator := '=';                                                                                                                 -- Special logic for non-child form pages
            end if;
            if rec.c011 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field1
                                 || l_child_operator
                                 || ''''
                                 || rec.c011
                                 || '''';

            end if;

            if rec.c012 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field2
                                 || l_child_operator
                                 || ''''
                                 || rec.c012
                                 || '''';
            end if;

            if rec.c013 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field3
                                 || l_child_operator
                                 || ''''
                                 || rec.c013
                                 || '''';
            end if;

            if rec.c014 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field4
                                 || l_child_operator
                                 || ''''
                                 || rec.c014
                                 || '''';
            end if;

            if rec.c015 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field5
                                 || l_child_operator
                                 || ''''
                                 || rec.c015
                                 || '''';
            end if;

            if rec.c016 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field6
                                 || l_child_operator
                                 || ''''
                                 || rec.c016
                                 || '''';
            end if;

            if rec.c017 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field7
                                 || l_child_operator
                                 || ''''
                                 || rec.c017
                                 || '''';
            end if;

            if rec.c018 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field8
                                 || l_child_operator
                                 || ''''
                                 || rec.c018
                                 || '''';
            end if;

            if rec.c019 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field9
                                 || l_child_operator
                                 || ''''
                                 || rec.c019
                                 || '''';
            end if;

            if rec.c020 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field10
                                 || l_child_operator
                                 || ''''
                                 || rec.c020
                                 || '''';
            end if;

            if rec.c021 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field11
                                 || l_child_operator
                                 || ''''
                                 || rec.c021
                                 || '''';
            end if;

            if rec.c022 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field12
                                 || l_child_operator
                                 || ''''
                                 || rec.c022
                                 || '''';
            end if;

            if rec.c023 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field13
                                 || l_child_operator
                                 || ''''
                                 || rec.c023
                                 || '''';
            end if;

            if rec.c024 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field14
                                 || l_child_operator
                                 || ''''
                                 || rec.c024
                                 || '''';
            end if;

            if rec.c025 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field15
                                 || l_child_operator
                                 || ''''
                                 || rec.c025
                                 || '''';
            end if;

            if rec.c026 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field16
                                 || l_child_operator
                                 || ''''
                                 || rec.c026
                                 || '''';
            end if;

            if rec.c027 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field17
                                 || l_child_operator
                                 || ''''
                                 || rec.c027
                                 || '''';
            end if;

            if rec.c028 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field18
                                 || l_child_operator
                                 || ''''
                                 || rec.c028
                                 || '''';
            end if;

            if rec.c029 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field19
                                 || l_child_operator
                                 || ''''
                                 || rec.c029
                                 || '''';
            end if;

            if rec.c030 is not null then
                l_child_query := l_child_query
                                 || ', '
                                 || l_child_parameter_prefix
                                 || l_child_target_field20
                                 || l_child_operator
                                 || ''''
                                 || rec.c030
                                 || '''';
            end if;

        end if;

        l_child_query := trim(leading ',' from l_child_query);
        l_err := ' [Check date]';

      -- Check date
        begin
            l_duedate := to_date ( rec."Due Date", 'dd-mm-yyyy' );
        exception
            when others then
                l_duedate := null;
                p_status := p_status
                            || 'Date conversion failed for due date '
                            || rec."Due Date"
                            || chr(12);

        end;

      -- Get existing record details

        l_err := ' [Get existing record details]';
        if rec.action = '<span aria-hidden="true" class="fa fa-pencil-square" style="color:darkgreen"></span> MATCH' then
            select
                master_id,
                master_approved_revision
            into
                l_master_id,
                l_approved_revision
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_url = rec."Unique ID 1"
                                 || rec."Unique ID 2"
                                 || rec."Unique ID 3" /* Filters to identify existing record - OBS: These must match the filters used in the beginning of the script to identify whether to update or insert the record */
                and master_title = rec."Title"
                and master_wf_id = p_workflow_id;

            l_err := ' [Update existing record details]';

         -------------------------------------
         -- Update existing record
         -------------------------------------
            update gom_process_master
            set
                master_parent_id = rec."Parent",
                master_duedate = l_duedate,
                master_type = l_type_id,
                master_title = rec."Title",
                source_system_ref = rec."Source ID",
                master_description = rec."Description",
                master_orgentity_id = l_orgentity_id
            where
                    master_id = l_master_id
                and current_revision = 1;

         -- https://insife.atlassian.net/browse/HLP-2329 (+ HLP-2920)
            if rec."Parent" is not null then
                begin
                    master.link_record(
                        p_master_id        => rec."Parent",
                        p_revision         => gom_current_prec_revision(rec."Parent"),
                        p_linked_master_id => l_master_id,
                        p_link_type_id     => 4,
                        p_reason           => 'Data load'
                    );

                end;
            end if;

         --------------------
         -- https://insife.atlassian.net/browse/HLP-2329 (+ HLP-2920)
         --------------------

         -- Update territories
            delete from gom_process_master_x_territory
            where
                    gxt_revision = gom_current_prec_revision(l_master_id)
                and gxt_master_id = l_master_id;

            if rec."Territory" is not null then
                l_err := ' [Decode territories]';
                l_multi_list := apex_string.split(rec."Territory", p_split);
                for i in 1..l_multi_list.count loop
                    begin
                        l_territory_id := data_load_decode_value(
                            p_text_value => trim(l_multi_list(i)),
                            p_lov_sql    => 'select territory a, territory_id b from view_territories_incl_alt union select iso2char a, territory_id b from view_territories_incl_alt'
                        );
                    exception
                        when others then
                            raise_application_error(-20001,
                                                    'The following territory / country was not found in HALO. Please add the value to the territories list, and re-load the Excel file: '
                                                    || l_multi_list(i)
                                                    || ' (found in line '
                                                    || rec.line#
                                                    || ')');
                    end;

                    if l_territory_id is not null then
                        gom_process_master_x_territory_add(
                            p_territory_id => l_territory_id,
                            p_master_id    => l_master_id
                        );
                    end if;

                end loop;

            end if;

         -- Update products
            delete from gom_process_master_x_product
            where
                    gxp_revision = gom_current_prec_revision(l_master_id)
                and gxp_master_id = l_master_id;

            if rec."Product" is not null then
                l_err := ' [Decode products]';
                l_multi_list := apex_string.split(rec."Product", p_split);
                for i in 1..l_multi_list.count loop
                    begin
                        l_product_id := data_load_decode_value(
                            p_text_value => trim(l_multi_list(i)),
                            p_lov_sql    => 'select product a, product_id b from view_products'
                        );
                    exception
                        when others then
                            raise_application_error(-20001,
                                                    'The following product was not found in HALO. Please add the value to the products list, and re-load the Excel file: '
                                                    || l_multi_list(i)
                                                    || ' (found in line '
                                                    || rec.line#
                                                    || ')');
                    end;

                    if l_product_id is not null then
                        gom_process_master_x_product_add(
                            p_product_id => l_product_id,
                            p_master_id  => l_master_id
                        );
                    end if;

                end loop;

            end if;

         -- Update studies
            delete from gom_orgentity_x_study
            where
                    org_revision = gom_current_prec_revision(l_master_id)
                and oxs_orgentityid = l_master_id;

            if rec."Study" is not null then
                l_err := ' [Decode studies]';
                l_multi_list := apex_string.split(rec."Study", p_split);
                for i in 1..l_multi_list.count loop
                    begin
                        l_study_id := data_load_decode_value(
                            p_text_value => trim(l_multi_list(i)),
                            p_lov_sql    => 'select study a, study_id b from view_studies'
                        );
                    exception
                        when others then
                            raise_application_error(-20001,
                                                    'The following study was not found in HALO. Please add the value to the study list, and re-load the Excel file: '
                                                    || l_multi_list(i)
                                                    || ' (found in line '
                                                    || rec.line#
                                                    || ')');
                    end;

                    if l_study_id is not null then
                        gom_orgentity_x_study_add(
                            p_study_id     => l_study_id,
                            p_orgentity_id => l_master_id
                        );
                    end if;

                end loop;

            end if;

            l_err := ' [Child form update]';

         -- Child form update
            if l_child_query is not null then
                begin
                    if l_page_id = 128 then                                                                                                                                              -- Org. entity forms
                        execute immediate 'update gom_orgentities set '
                                          || l_child_query
                                          || ' where current_revision = 1 and ORGENTITIES_ID = '
                                          || l_master_id;
                    else                                                                                                                                                                -- Normal child forms
                        execute immediate 'BEGIN GOM_UPDATE_CHILD_RECORD(P_CHILD_ID => '
                                          || l_master_id
                                          || ', P_PAGE_ID => '
                                          || l_page_id
                                          || ', '
                                          || l_child_query
                                          || '); END;';
                    end if;

                exception
                    when others then
                        l_err := 'Failed to run update query for line '
                                 || l_line_no
                                 || '. '
                                 || sqlerrm;
                        if l_page_id = 128 then
                            gom_write_log('ERROR: GOM_DATA_LOAD failed to run query: '
                                          || 'update gom_orgentities set '
                                          || l_child_query
                                          || ' where current_revision = 1 and ORGENTITIES_ID = ' || l_master_id);
                        else
                            gom_write_log('ERROR: GOM_DATA_LOAD failed to run query: '
                                          || 'BEGIN GOM_UPDATE_CHILD_RECORD(P_CHILD_ID => '
                                          || l_newrecord
                                          || ', P_PAGE_ID => '
                                          || l_page_id
                                          || ', '
                                          || l_child_query || '); END;');
                        end if;

                        update gom_data_load_history
                        set
                            status = 'Error: We could not update the data in the details form. Please check data in line '
                                     || rec.line#
                                     || '. Please make sure that code list values are present in HALO. '
                                     || chr(13)
                                     || chr(13)
                                     || 'For further details, you might share the following details with your system administration: '
                                     || chr(13)
                                     || chr(13)
                                     || 'Error: '
                                     || l_err
                                     || chr(13)
                                     || chr(13)
                                     || 'The exact update statement is logged in the HALO Application log.'
                        where
                            loadid = p_collection;

                        commit;
                        return;
                end;
            end if;

            if p_complete_workflow = 1 then
            -- Complete workflow on record
                gom_wf_instance_allcomplete(
                    instance_id   => gom_wf_current_task_inst_id(l_master_id),
                    dueby         => null,
                    processeddate => current_date
                );
            end if;

            p_status_updated := p_status_updated + 1;
            l_err := ' [Insert new record]';
      -------------------------------------
      -- Insert (NEW record)
      -------------------------------------
        elsif rec.action = '<span aria-hidden="true" class="fa fa-plus-square" style="color:orange"></span> NEW' then
            gom_create_new_record(
                p_parent_id      => rec."Parent",
                p_wf_coreprocess => l_coreprocess,
                p_study_id       => null,
                p_org_dest_id    => null,
                p_orgentity_id   => l_orgentity_id,
                p_product_id     => null,
                p_title          => rec."Title",
                p_source_id      => rec."Source ID",
                p_wf_id          => p_workflow_id,
                p_description    => rec."Description",
                p_type           => l_type_id,
                p_comments       => null,
                p_duedate        => l_duedate,
                p_new_record     => l_newrecord,
                p_master_url     => rec."Unique ID 1"
                                || rec."Unique ID 2"
                                || rec."Unique ID 3",
                p_schedule       => 1
            );                                                                                      -- Change to 1 to schedule the workflow on loaded records

            l_err := ' [Insert territories]';

         -- https://insife.atlassian.net/browse/HLP-2329 (+ HLP-2920)
            if rec."Parent" is not null then
                begin
                    master.link_record(
                        p_master_id        => rec."Parent",
                        p_revision         => gom_current_prec_revision(rec."Parent"),
                        p_linked_master_id => l_newrecord,
                        p_link_type_id     => 4,
                        p_reason           => 'Data load'
                    );

                end;
            end if;

         -- Insert territories
            if rec."Territory" is not null then
                l_multi_list := apex_string.split(rec."Territory", p_split);
                for i in 1..l_multi_list.count loop
                    begin
                        l_territory_id := data_load_decode_value(
                            p_text_value => trim(l_multi_list(i)),
                            p_lov_sql    => 'select territory a, territory_id b from view_territories_incl_alt union select iso2char a, territory_id b from view_territories_incl_alt'
                        );
                    exception
                        when others then
                            l_territory_id := null;                                                                                                                                  -- No decode value found
                    end;

                    if l_territory_id is not null then
                        gom_process_master_x_territory_add(
                            p_territory_id => l_territory_id,
                            p_master_id    => l_newrecord
                        );
                    end if;

                end loop;

            end if;

            l_err := ' [Insert products]';

         -- Insert products
            if rec."Product" is not null then
                l_multi_list := apex_string.split(rec."Product", p_split);
                for i in 1..l_multi_list.count loop
                    begin
                        l_product_id := data_load_decode_value(
                            p_text_value => trim(l_multi_list(i)),
                            p_lov_sql    => 'select product a, product_id b from view_products'
                        );
                    exception
                        when others then
                            l_product_id := null;                                                                                                                                    -- No decode value found
                    end;

                    if l_product_id is not null then
                        gom_process_master_x_product_add(
                            p_product_id => l_product_id,
                            p_master_id  => l_newrecord
                        );
                    end if;

                end loop;

            end if;

            l_err := ' [Insert studies]';

         -- Insert studies
            if rec."Study" is not null then
                l_multi_list := apex_string.split(rec."Study", p_split);
                for i in 1..l_multi_list.count loop
                    begin
                        l_study_id := data_load_decode_value(
                            p_text_value => trim(l_multi_list(i)),
                            p_lov_sql    => 'select study a, study_id b from view_studies'
                        );
                    exception
                        when others then
                            l_study_id := null;                                                                                                                                      -- No decode value found
                    end;

                    if l_study_id is not null then
                        gom_orgentity_x_study_add(
                            p_study_id     => l_study_id,
                            p_orgentity_id => l_newrecord
                        );
                    end if;

                end loop;

            end if;

            l_err := ' [Insert child form] ';

         -- Child form insert
            if l_child_query is not null then
                begin
                    if l_page_id = 128 then                                                   -- Org. entity forms (update, since org. entity child forms are created automatically in GOM_CREATE_NEW_RECORD)
                        execute immediate 'update gom_orgentities set '
                                          || l_child_query
                                          || ' where current_revision = 1 and ORGENTITIES_ID = '
                                          || l_newrecord;
                    else                                                                                                                                                                 -- Normal child form
                        execute immediate 'BEGIN GOM_CREATE_CHILD_RECORD(P_CHILD_ID => '
                                          || l_newrecord
                                          || ', P_PAGE_ID => '
                                          || l_page_id
                                          || ', '
                                          || l_child_query
                                          || '); END;';
                    end if;

                exception
                    when others then
                        l_err := 'Failed to run update query for line '
                                 || l_line_no
                                 || '. '
                                 || sqlerrm;
                        if l_page_id = 128 then
                            gom_write_log('ERROR: GOM_DATA_LOAD failed to run query: update gom_orgentities set '
                                          || l_child_query
                                          || ' where current_revision = 1 and ORGENTITIES_ID = ' || l_newrecord);
                        else
                            gom_write_log('ERROR: GOM_DATA_LOAD failed to run query: '
                                          || 'BEGIN GOM_CREATE_CHILD_RECORD(P_CHILD_ID => '
                                          || l_newrecord
                                          || ', P_PAGE_ID => '
                                          || l_page_id
                                          || ', '
                                          || l_child_query || '); END;');
                        end if;

                        update gom_data_load_history
                        set
                            status = 'Error: We could not insert the data in the details form. Please check data in line '
                                     || rec.line#
                                     || '. Please make sure that code list values are present in HALO. '
                                     || chr(13)
                                     || chr(13)
                                     || 'For further details, you might share the following details with your system administration: '
                                     || chr(13)
                                     || chr(13)
                                     || 'Error: '
                                     || l_err
                                     || chr(13)
                                     || chr(13)
                                     || 'New record: '
                                     || l_newrecord
                                     || '. The exact insert statement is logged in the HALO Application log.'
                        where
                            loadid = p_collection;

                        commit;
                        return;
                end;
            end if;

            p_status_inserted := p_status_inserted + 1;
        else
         -- Skip record (multiple matching occurrences found in HALO)
            p_status_ignored := p_status_ignored + 1;
        end if;

      /*
      if mod(l_line_no, 100) = 0 then
          begin
            UPDATE GOM_DATA_LOAD_HISTORY
                  SET
                  STATUS = 'LOADED LINE ' || L_LINE_NO
                  WHERE "LOADID" = p_collection;
                  commit;
            end;
      end if;
      */

        commit;
    end loop;

    update gom_data_load_history
    set
        status = '[12/12] DATA LOADED ('
                 || l_line_no
                 || ' LINES LOADED)'
    where
        loadid = p_collection;

    commit;

   -- Cleanup
    delete from gom_data_loader_staging_final
    where
        loadid = p_collection;

    update gom_data_load_history
    set
        endtime = current_timestamp,
        status = 'DATA LOAD COMPLETED',
        inserted = p_status_inserted,
        updated = p_status_updated,
        deleted = p_status_nullified,
        failed = p_status_ignored
    where
        loadid = p_collection;

    commit;
    p_status := 'DATA LOAD COMPLETED';
exception
    when others then
        l_status_updated := p_status_updated;
        l_status_inserted := p_status_inserted;
        l_status_ignored := p_status_ignored;
        l_status_nullified := p_status_nullified;
        begin
            select
                status
            into l_status
            from
                gom_data_load_history
            where
                loadid = p_collection;

        exception
            when others then
                null;
        end;

        l_err := 'Error: We encountered a problem loading data and need your intervention. The error occurred here: '
                 || l_status
                 || ' (Processing line: '
                 || l_line_no
                 || ').'
                 || chr(13)
                 || chr(13)
                 || 'The following details might help identifying the data causing the problem: '
                 || l_err
                 || chr(13)
                 || chr(13)
                 || 'Details: '
                 || sqlerrm;

        p_status := l_err;
        update gom_data_load_history
        set
            status = l_err,
            inserted = l_status_inserted,
            updated = l_status_updated,
            deleted = l_status_nullified,
            failed = l_status_ignored
        where
            loadid = p_collection;

        commit;
end;
/

