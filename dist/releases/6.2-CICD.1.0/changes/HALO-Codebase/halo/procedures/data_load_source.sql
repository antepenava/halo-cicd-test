-- liquibase formatted sql
-- changeset HALO:1764246454449 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\data_load_source.sql
-- sqlcl_snapshot src/database/halo/procedures/data_load_source.sql:null:29a409f636f667efd1c68c332a4e1f9442167ef0:create

create or replace procedure halo.data_load_source (
    p_collection_id in varchar2,
    p_col_header_id in varchar2,
    p_file_chooser  in varchar2,
    p_template_id   in varchar2,
    p_nullify       in number default 0,
    p_status        out varchar2
) is
   ------------------------------------------------
   -- Purpose:            Loads SOURCE data from an Excel-file into HALO
   --                     P_COLLECTION_ID > :P122_COLLECTION_ID
   --                 P_COL_HEADER_ID > :P122_COLLECTION_HEADER_ID
   --                     P_FILE_CHOOSER > :P122_FILE_CHOOSER
   --                     P_NULLIFY > :P122_NULLIFY
   -- Changes:            1.0, 2020-11-10 PSP (HALO 2.3.1)
   --                     2.0, 2025-05-19 JD, HLP-13171 Re-introducing mapping ID column GOM_DL_PAGE_IMP_ID (former ID)
   ------------------------------------------------
    l_child1             varchar2(10);
    l_child2             varchar2(10);
    l_child3             varchar2(10);
    l_child4             varchar2(10);
    l_child5             varchar2(10);
    l_child6             varchar2(10);
    l_child7             varchar2(10);
    l_child8             varchar2(10);
    l_child9             varchar2(10);
    l_child10            varchar2(10);
    l_child11            varchar2(10);
    l_child12            varchar2(10);
    l_child13            varchar2(10);
    l_child14            varchar2(10);
    l_child15            varchar2(10);
    l_child16            varchar2(10);
    l_child17            varchar2(10);
    l_child18            varchar2(10);
    l_child19            varchar2(10);
    l_child20            varchar2(10);
    l_organization       varchar2(10);
    l_product            varchar2(10);
    l_territory          varchar2(10);
    l_study              varchar2(10);
    l_title              varchar2(10);
    l_type               varchar2(10);
    l_type_fixed         varchar2(500);
    l_organization_fixed varchar2(500);
    l_workflow_parent    varchar2(10);
    l_parent             varchar2(10);
    l_due                varchar2(10);
    l_workflow           number;
    l_unique_id_1        varchar2(255);
    l_unique_id_2        varchar2(255);
    l_unique_id_3        varchar2(255);
    l_source_id          varchar2(255);
    l_parent_source_id   varchar2(255);
    l_description        varchar2(255);
    l_head1              varchar2(255);
    l_head2              varchar2(255);
    l_head3              varchar2(255);
    l_head4              varchar2(255);
    l_head5              varchar2(255);
    l_head6              varchar2(255);
    l_head7              varchar2(255);
    l_head8              varchar2(255);
    l_head9              varchar2(255);
    l_head10             varchar2(255);
    l_head11             varchar2(255);
    l_head12             varchar2(255);
    l_head13             varchar2(255);
    l_head14             varchar2(255);
    l_head15             varchar2(255);
    l_head16             varchar2(255);
    l_head17             varchar2(255);
    l_head18             varchar2(255);
    l_head19             varchar2(255);
    l_head20             varchar2(255);
    l_mainhead1          varchar2(255);
    l_mainhead2          varchar2(255);
    l_mainhead3          varchar2(255);
    l_mainhead4          varchar2(255);
    l_mainhead5          varchar2(255);
    l_mainhead6          varchar2(255);
    l_mainhead7          varchar2(255);
    l_mainhead8          varchar2(255);
    l_mainhead9          varchar2(255);
    l_mainhead10         varchar2(255);
    l_mainhead11         varchar2(255);
    l_mainhead12         varchar2(255);
    l_mainhead13         varchar2(255);
    l_err                varchar2(4000);
begin
    insert into gom_data_load_history (
        loadid,
        user_login_id,
        starttime,
        endtime,
        status,
        inserted,
        updated,
        deleted,
        failed,
        template
    ) values ( p_collection_id,
               v('APP_USER'),
               current_timestamp,
               null,
               'LOADING SOURCE DATA...',
               0,
               0,
               0,
               0,
               p_template_id );

    commit;

   -- Child elements
    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child1,
            l_head1
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child2,
            l_head2
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 2;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child3,
            l_head3
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 3;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child4,
            l_head4
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 4;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child5,
            l_head5
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 5;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child6,
            l_head6
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 6;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child7,
            l_head7
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 7;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child8,
            l_head8
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 8;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child9,
            l_head9
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 9;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child10,
            l_head10
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 10;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child11,
            l_head11
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 11;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child12,
            l_head12
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 12;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child13,
            l_head13
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 13;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child14,
            l_head14
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 14;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child15,
            l_head15
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 15;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child16,
            l_head16
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 16;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child17,
            l_head17
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 17;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child18,
            l_head18
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 18;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child19,
            l_head19
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 19;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_child20,
            l_head20
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_page is not null
            and gom_dl_page_imp_id = 20;

    exception
        when no_data_found then
            null;
    end;

   -- Main record
    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name,
            gom_dl_map_target_field_value
        into
            l_organization,
            l_mainhead1,
            l_organization_fixed
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[ORGANIZATION]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_product,
            l_mainhead2
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[PRODUCT]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_territory,
            l_mainhead3
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[TERRITORY]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_study,
            l_mainhead4
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[STUDY]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_title,
            l_mainhead5
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[TITLE]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name,
            gom_dl_map_target_field_value
        into
            l_type,
            l_mainhead6,
            l_type_fixed
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[TYPE]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_parent,
            l_mainhead7
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[PARENT]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_due,
            l_mainhead9
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[DUE]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_unique_id_1,
            l_mainhead10
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[UNIQUE ID 1]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_unique_id_2,
            l_mainhead10
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[UNIQUE ID 2]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_unique_id_3,
            l_mainhead10
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[UNIQUE ID 3]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_source_id,
            l_mainhead11
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[SOURCE_ID]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_parent_source_id,
            l_mainhead12
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[PARENT_SOURCE_ID]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            gom_dl_map_source_field,
            gom_dl_col_name
        into
            l_description,
            l_mainhead13
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[DESCRIPTION]'
            and rownum = 1;

    exception
        when no_data_found then
            null;
    end;

   -- Workflow
    begin
        select
            to_number(gom_dl_map_target_field_value)
        into l_workflow
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[WORKFLOW]'
            and rownum = 1;

    exception
        when others then
            null;
    end;

    begin
        select
            to_number(gom_dl_map_target_field_value)
        into l_workflow_parent
        from
            gom_data_load_templates
        where
                gom_dl_map_name = p_template_id
            and gom_dl_map_target_item_name = '[PARENT WORKFLOW]'
            and rownum = 1;

    exception
        when others then
            null;
    end;

    if apex_collection.collection_exists(p_collection_name => p_col_header_id) then
        apex_collection.delete_collection(p_collection_name => p_col_header_id);
    end if;

   -- Cleanup

    begin
        delete from gom_data_loader_staging
        where
            loadid = p_collection_id;

    exception
        when others then
            null;
    end;

   -- Load source data
    update gom_data_load_history
    set
        status = '[1/12] Reading data from Excel and removing formatting - please leave this screen open until the loading is complete..'
    where
        loadid = p_collection_id;

    commit;
    xlsx_parser.parse(
        p_xlsx_name          => p_file_chooser,
        p_collection_id      => p_collection_id,
        p_dl_id              => gom_data_loader_staging_id_seq.nextval,
        p_child1             => l_child1,
        p_child2             => l_child2,
        p_child3             => l_child3,
        p_child4             => l_child4,
        p_child5             => l_child5,
        p_child6             => l_child6,
        p_child7             => l_child7,
        p_child8             => l_child8,
        p_child9             => l_child9,
        p_child10            => l_child10,
        p_child11            => l_child11,
        p_child12            => l_child12,
        p_child13            => l_child13,
        p_child14            => l_child14,
        p_child15            => l_child15,
        p_child16            => l_child16,
        p_child17            => l_child17,
        p_child18            => l_child18,
        p_child19            => l_child19,
        p_child20            => l_child20,
        p_organization       => l_organization,
        p_product            => l_product,
        p_territory          => l_territory,
        p_study              => l_study,
        p_title              => l_title,
        p_type               => l_type,
        p_type_fixed         => l_type_fixed,
        p_organization_fixed => l_organization_fixed,
        p_workflow_parent    => l_workflow_parent,
        p_parent             => l_parent,
        p_due                => l_due,
        p_workflow           => l_workflow,
        p_unique_id_1        => l_unique_id_1,
        p_unique_id_2        => l_unique_id_2,
        p_unique_id_3        => l_unique_id_3,
        p_source_id          => l_source_id,
        p_parent_source_id   => l_parent_source_id,
        p_description        => l_description
    );

    update gom_data_load_history
    set
        status = '[2/12] Setting up mapping of columns between your Excel document and HALO..'
    where
        loadid = p_collection_id;

    commit;
   -- Load source data headers
    apex_collection.create_collection_from_query(
        p_collection_name => p_col_header_id,
        p_query           => 'select ''LINE#'' col01,
            '''
                   || nvl(l_mainhead1, '')
                   || ''' as col02,
            '''
                   || nvl(l_mainhead2, '')
                   || ''' as col03,
            '''
                   || nvl(l_mainhead3, '')
                   || ''' as col04,
            '''
                   || nvl(l_mainhead4, '')
                   || ''' as col05,
            '''
                   || nvl(l_mainhead5, '')
                   || ''' as col06,
            '''
                   || nvl(l_mainhead6, '')
                   || ''' as col07,
            '''
                   || nvl(l_mainhead7, '')
                   || ''' as col08,
            '''
                   || nvl(l_mainhead8, '')
                   || ''' as col09,
            '''
                   || nvl(l_mainhead9, '')
                   || ''' as col10,
            '''
                   || nvl(l_head1, '')
                   || ''' as col11,
            '''
                   || nvl(l_head2, '')
                   || ''' as col12,
            '''
                   || nvl(l_head3, '')
                   || ''' as col13,
            '''
                   || nvl(l_head4, '')
                   || ''' as col14,
            '''
                   || nvl(l_head5, '')
                   || ''' as col15,
            '''
                   || nvl(l_head6, '')
                   || ''' as col16,
            '''
                   || nvl(l_head7, '')
                   || ''' as col17,
            '''
                   || nvl(l_head8, '')
                   || ''' as col18,
            '''
                   || nvl(l_head9, '')
                   || ''' as col19,
            '''
                   || nvl(l_head10, '')
                   || ''' as col20, 
            '''
                   || nvl(l_head11, '')
                   || ''' as col21,
            '''
                   || nvl(l_head12, '')
                   || ''' as col22,
            '''
                   || nvl(l_head13, '')
                   || ''' as col23,
            '''
                   || nvl(l_head14, '')
                   || ''' as col24,
            '''
                   || nvl(l_head15, '')
                   || ''' as col25,
            '''
                   || nvl(l_head16, '')
                   || ''' as col26,
            '''
                   || nvl(l_head17, '')
                   || ''' as col27,
            '''
                   || nvl(l_head18, '')
                   || ''' as col28,
            '''
                   || nvl(l_head19, '')
                   || ''' as col29,
            '''
                   || nvl(l_head20, '')
                   || ''' as col30,
            '''
                   || nvl(l_mainhead11, '')
                   || ''' as col36,
            '''
                   || nvl(l_mainhead12, '')
                   || ''' as col37,
            '''
                   || nvl(l_mainhead13, '')
                   || ''' as col38 
          from dual',
        p_generate_md5    => 'NO'
    );

    update gom_data_load_history
    set
        status = '[3/12] Determining if we should update existing records or add data as new records (this could take a while - we are searching HALO for records matching the unique keys in your data)..'
    where
        loadid = p_collection_id;

    commit;

   ----------------------------
   -- Determine if we update or add
   ----------------------------
    if p_nullify = 2 then                                                                                                                                                                   -- Delete all
      -- Add
        update gom_data_loader_staging
        set
            c031 = '<span aria-hidden="true" class="fa fa-plus-square" style="color:orange"></span> NEW'
        where
            loadid = p_collection_id;

    else
      -- update
        update gom_data_loader_staging
        set
            c031 = '<span aria-hidden="true" class="fa fa-pencil-square" style="color:darkgreen"></span> MATCH'
        where
                (
                    select
                        count(1)
                    from
                        gom_process_master
                    where
                            current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and master_url = c033
                                         || c034
                                         || c035
                        and master_title = c006
                        and master_wf_id = l_workflow
                ) = 1
            and loadid = p_collection_id;

      -- Add
        update gom_data_loader_staging
        set
            c031 = '<span aria-hidden="true" class="fa fa-plus-square" style="color:orange"></span> NEW'
        where
            not exists (
                select
                    1
                from
                    gom_process_master
                where
                        current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and master_url = c033
                                     || c034
                                     || c035
                    and master_title = c006
                    and master_wf_id = l_workflow
            )
                and loadid = p_collection_id;

      -- Failed (multiple existing records found)
        update gom_data_loader_staging
        set
            c031 = '<span aria-hidden="true" class="fa fa-exception" style="color:red"></span> FAILED'
        where
            c031 is null
            and loadid = p_collection_id;

    end if;

   -- Obs: Do not change this - the status is used as a keyword on page 122 to stop the loading process.
    update gom_data_load_history
    set
        status = 'SOURCE DATA LOADED'
    where
        loadid = p_collection_id;

    commit;
    p_status := 'SOURCE DATA LOADED';
exception
    when others then
        l_err := sqlerrm;
        update gom_data_load_history
        set
            status = 'We could not load the Excel document - most likely, this is caused by data which are not accepted by the loader (invalid date formats etc.)'
                     || chr(13)
                     || chr(13)
                     || 'The following details might help you identifying the exact reason for the error: '
                     || chr(13)
                     || l_err
        where
            loadid = p_collection_id;

end;
/

