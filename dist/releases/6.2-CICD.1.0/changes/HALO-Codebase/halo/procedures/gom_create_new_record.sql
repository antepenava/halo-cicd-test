-- liquibase formatted sql
-- changeset HALO:1764324918679 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_new_record.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_new_record.sql:null:1ad4b4cb1dbbe7fcd6fd244f1edcb4311133eeb5:create

create or replace procedure halo.gom_create_new_record (
    p_parent_id                  in number default null,
    p_wf_coreprocess             in number,
    p_study_id                   in number default null,
    p_org_dest_id                in number default null,
    p_orgentity_id               in number default null,
    p_territory_id               in number default null,
    p_product_id                 in number default null,
    p_title                      in gom_process_master.master_title%type,
    p_wf_id                      in number,
    p_description                gom_process_master.master_description%type default null,
    p_type                       in number default null,
    p_comments                   in varchar2 default null,
    p_duedate                    in date default null,
    p_new_record                 out number,
    p_master_url                 in varchar2 default null,
    p_schedule                   number default 1,
    p_contents                   clob default null,
    p_priority                   number default null,
    p_wf_task_id                 number default null,
    p_source_id                  varchar2 default null,
    p_source_notes               varchar2 default null,
    p_attachments                clob default null, -- Comma separted presigned url list
    p_filenames                  varchar2 default null,
    p_clobbase64_attachment_flag number default null,
    p_tag                        varchar2 default null,
    p_recipient                  varchar2 default null,
    p_master_id                  in number default null,
    p_language_code              in varchar2 default null
) is
   ------------------------------------------------
   -- Purpose:           This procedure creates a new process record and starts the workflow for the selected task
   -- Input/Output:      p_wf_coreprocess: 
   -- Changes:            1.0, 2019-09-08, Created (PSP)
   --                     2.0, 2019-09-26, Added custom logic for Org. entities (PSP)
   --                     3.0, 2019-12-30 PSP, Updated error log call (fixed error in the text referring to incorrect procedure). Updated default addition of org. entities to the responsibility of the creators entity to include internal entities only
   --                     4.0 2020-04-01 PSP, ORGENTITIES_X_ORGENTITIES replaced with new table (gom_orgentity_x_orgentity) (HALO 2.2)
   --                                          Added automatic creation of child records if a default form is defined in the workflow configuration
   --                     5.0 2020-10-08 PSP, Added p_schedule: 1 = start workflow, 0 = do not start workflow (default is 1)             
   --                     6.0, 2021-11-15 PSP, Added p_contents and p_priority (HALO 4.0)                                  
   --                     7.0, 2021-12-03 PSP, Added p_wf_task_id (HALO 4.0)
   --                     7.1, 2021-12-11 PSP, Updated to retrieve wf_id from wf_task_id (if wf_id is not provided) 
   --                     7.2, 2022-03-16 PSP, Added SOURCE_SYSTEM_REF
   --                     7.3, 2022-04-08 PSP, Removed WF ID 1221 (Agreements) from the procedure as these are now no longer consider as an Org. record. https://insife.atlassian.net/browse/HLP-1902
   --                     7.4, 2022-08-22 AJ,  HLP-841 attachment to be included into incoming correspondence
   --                     7.5, 2022-09-06 AJ,  HLP-2110 added p_CLOBBASE64_attachment_flag to for azure mail
   --                     7.6, 2022-10-09 PSP, https://insife.atlassian.net/browse/HLP-2484 - Added ability to create keywords, cleanup logging (a lot of debug level logging removed)
   --                     7.7, 2022-11-04 PSP, Added p_recipient, https://insife.atlassian.net/browse/HLP-2730 
   --                     8.0, 2022-12-13 PSP, Added optional parameter p_master_id - https://insife.atlassian.net/browse/HLP-3142  
   --                     9.0, 2022-02-02 PSP, Updated order of gom_orgentity related updates   https://insife.atlassian.net/browse/HLP-3707
   --                    10.0, 2024-02-13 CSP, HLP-7132: Updated to conditionally insert v('APP_USER') into GOM_MASTER_PROCESS.MASTER_USER_ID if GOM_WF.WF_ASSIGN_ON_CREATE is set to 1. Also minor formatting change in main INSERT INTO statement.
   --                    10.1, 2024-10-17 AJ, HLP-10512: Added local language parameter to save in gom_proess_master.
   ------------------------------------------------ 
    v_process_record_id   number;
    v_wf_task_id          number := p_wf_task_id;
    v_wf_task_instance_id number;
    v_record_default_form number;
    v_wf_id               number := p_wf_id;
    type url_list is
        table of clob index by pls_integer;
    url_tab               url_list;
    type filename_list is
        table of varchar2(400) index by pls_integer;
    filename_tab          filename_list;
    l_cnt                 number := 0;
    l_id                  number;
begin
    halo_db_logger.write_log('CORE',
                             'HALO',
                             null,
                             'GOM_CREATE_NEW_RECORD',
                             1,
                             'BEGIN '
                             || ' p_parent_id      = '
                             || p_parent_id
                             || ' p_wf_coreprocess = '
                             || p_wf_coreprocess
                             || ' p_study_id       = '
                             || p_study_id
                             || ' p_org_dest_id    = '
                             || p_org_dest_id
                             || ' p_orgentity_id   = '
                             || p_orgentity_id
                             || ' p_territory_id   = '
                             || p_territory_id
                             || ' p_product_id     = '
                             || p_product_id
                             || ' p_title          = '
                             || p_title
                             || ' p_wf_id          = '
                             || p_wf_id
                             || ' p_description    = '
                             || p_description
                             || ' p_type           = '
                             || p_type
                             || ' p_comments       = '
                             || p_comments
                             || ' p_duedate        = '
                             || to_char(p_duedate, 'rrrr/mm/dd hh24:mi:ss')
                             || ' p_new_record     = '
                             || p_new_record
                             || ' p_master_url     = '
                             || p_master_url
                             || ' p_schedule       = '
                             || p_schedule
                             || ' p_contents       = '
                             || to_char(substr(p_contents, 1, 2000))
                             || ' p_priority       = '
                             || p_priority
                             || ' p_wf_task_id     = '
                             || p_wf_task_id
                             || ' p_source_id      = '
                             || p_source_id
                             || ' p_source_notes   = '
                             || p_source_notes);
   -- Set security context
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    if
        v_wf_id is null
        and v_wf_task_id is not null
    then
        select
            wf_id
        into v_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = v_wf_task_id;

    end if;
   -- Create process record 
    insert into gom_process_master (
        gom_process_master_id,
        source_system_ref,
        master_orgentity_dest_id,
        master_user_id,-- 10.0 Addition by CSP for HLP-7132.
        master_orgentity_id,
        master_product_id,
        master_study_id,
        master_title,
        master_wf_id,
        master_coreprocess,
        master_id,
        revision,
        master_description,
        current_revision,
        master_parent_id,
        master_type,
        master_approved_revision,
        master_duedate,
        master_url,
        master_deactivated,
        master_contents,
        master_priority,
        master_notes,
        local_language_code
    ) values ( seq_gom_process_master_pk.nextval,
               p_source_id,
               p_org_dest_id,
               (
                   select
                       case
                           when wf.wf_assign_on_create = 1 then
                               v('APP_USER')
                           else
                               null
                       end
                   from
                       gom_wf wf
                   where
                       wf.wf_id = v_wf_id
               ),-- 10.0 Addition by CSP for HLP-7132
               p_orgentity_id,
               p_product_id,
               p_study_id,
               p_title,
               v_wf_id,
               p_wf_coreprocess,
               nvl(p_master_id, gom_process_master_seq.nextval),
               1,
               p_description,
               1,
               p_parent_id,
               p_type,
               0,
               p_duedate,
               p_master_url,
               0,
               p_contents,
               p_priority,
               p_source_notes,
               p_language_code ) returning master_id into v_process_record_id;

    halo_db_logger.write_log('CORE',
                             'HALO',
                             null,
                             'GOM_CREATE_NEW_RECORD',
                             1,
                             'INFO: Insert into GOM_PROCESS_MASTER passed. New MASTER_ID: ' || to_char(v_process_record_id));
   
   -- Territory (one territory can be added through this function - even though we support multi territory access)
    if p_territory_id is not null then
        gom_process_master_x_territory_add(
            p_territory_id => p_territory_id,
            p_master_id    => v_process_record_id
        );
    end if;
   -- Default details form page
    begin
        select
            wf_default_details_form
        into v_record_default_form
        from
            gom_wf
        where
            wf_id = p_wf_id;

    exception
        when no_data_found then
            halo_db_logger.write_log('CORE', 'HALO', null, 'GOM_CREATE_NEW_RECORD', 1,
                                     'INFO: NO_DATA_FOUND in the query to the WF_DEFAULT_DETAILS_FORM table. v_record_default_form continues as null.'
                                     );
    end;

    if v_record_default_form is not null then
        gom_create_child_record(
            p_child_revision => 1,
            p_child_id       => v_process_record_id,
            p_page_id        => v_record_default_form
        );
    end if;
   -- Org entities
   -- Add the org. entity to itself
    if p_wf_id in ( 83, 1282 ) then
        insert into gom_orgentities (
            orgentities_id,
            revision
        ) values ( v_process_record_id,
                   1 );

        gom_orgentity_x_orgentity_add(
            p_oxo_orgentity_linked_id => v_process_record_id,
            p_orgentity_id            => v_process_record_id
        );
    end if;
   -- Special logic for org. entities - Add the new org. entity to the current users subscribed org. entities 
   -- if the new entity created is an internal/external entity (i.e. allow the user to see records from another entity created by the user)
    if
        p_wf_id in ( 83, 1282 )
        and v('APP_USER') is not null
    then
        gom_orgentity_x_orgentity_add(
            p_oxo_orgentity_linked_id => v_process_record_id,
            p_orgentity_id            => gom_user_orgentity(v('APP_USER'))
        );
    end if;
   --Add attachements
    if
        nvl(
            dbms_lob.getlength(p_attachments),
            0
        ) > 0
        and p_filenames is not null
    then
        for i in (
            with rws as (
                select
                    p_attachments str
                from
                    dual
            )
            select
                regexp_substr(str, '[^,]+', 1, level) value
            from
                rws
            connect by
                level <= length(str) - length(replace(str, ',')) + 1
        ) loop
            l_cnt := l_cnt + 1;
            url_tab(l_cnt) := i.value;
        end loop;

        l_cnt := 0;
        for i in (
            with rws as (
                select
                    p_filenames str
                from
                    dual
            )
            select
                regexp_substr(str, '[^,]+', 1, level) value
            from
                rws
            connect by
                level <= length(str) - length(replace(str, ',')) + 1
        ) loop
            l_cnt := l_cnt + 1;
            filename_tab(l_cnt) := i.value;
        end loop;

        l_cnt := 0;
        for v_url in url_tab.first..url_tab.last loop
            l_cnt := l_cnt + 1;
            if p_clobbase64_attachment_flag = 1 then
                gom_add_attachment(
                    p_master_id => v_process_record_id,
                    p_revision  => 1,
                    p_filename  => filename_tab(l_cnt),
                    p_title     => filename_tab(l_cnt),
                    p_blob      => apex_web_service.clobbase642blob(p_clob => url_tab(l_cnt)),
                    p_id        => l_id
                );

                halo_db_logger.write_log('CORE',
                                         'HALO',
                                         null,
                                         'GOM_CREATE_NEW_RECORD',
                                         1,
                                         'INFO: Attachment inserted: ' || filename_tab(l_cnt));

            else
                gom_add_attachment(
                    p_master_id => v_process_record_id,
                    p_revision  => 1,
                    p_filename  => filename_tab(l_cnt),
                    p_title     => filename_tab(l_cnt),
                    p_blob      => gom_download_url_object_blob(url_tab(l_cnt)),
                    p_id        => l_id
                );

                halo_db_logger.write_log('CORE',
                                         'HALO',
                                         null,
                                         'GOM_CREATE_NEW_RECORD',
                                         1,
                                         'INFO: Attachment inserted: ' || filename_tab(l_cnt));

            end if;

        end loop;

    end if;

    if p_tag is not null then
        gom_add_keywords(
            p_master_id   => v_process_record_id,
            p_keyword     => p_tag,
            p_context     => 'TAG',
            p_confidence  => null,
            p_update      => 1,
            p_score       => null,
            p_modified_by => 'Record creation procedure'
        );
    end if;
   -- Add p_recipient
    if p_recipient is not null then
        insert into gom_notifications (
            notif_id,
            master_id,
            master_revision,
            recipient
        ) values ( gom_notifications_seq.nextval,
                   v_process_record_id,
                   1,
                   p_recipient );

    end if; 
   -- Schedule workflow
    if
        v_process_record_id is not null
        and p_schedule = 1
    then
      -- Get first task of the relevant workflow if not provided in the call
        if v_wf_task_id is null then
            v_wf_task_id := gom_get_first_wf_task_id(p_wf_id);
        end if;
        if v_wf_task_id is not null then
            sdb_wf_new_task_instance(
                workflow_id       => v_wf_id,
                task_id           => v_wf_task_id,
                processrecord_id  => v_process_record_id,
                prec_revision     => 1,
                notes             => p_comments,
                origin_id         => p_territory_id,
                v_instance_id_out => v_wf_task_instance_id
            );

            halo_db_logger.write_log('CORE',
                                     'HALO',
                                     null,
                                     'GOM_CREATE_NEW_RECORD',
                                     1,
                                     'INFO: SDB_WF_NEW_TASK_INSTANCE passed, new instance ID: ' || to_char(v_wf_task_instance_id));

        end if;

    end if;

    p_new_record := v_process_record_id;
    halo_db_logger.write_log('CORE', 'HALO', null, 'GOM_CREATE_NEW_RECORD', 1,
                             'INFO: END of GOM_CREATE_NEW_RECORD, without exception');
exception
    when others then
        halo_db_logger.write_log('CORE',
                                 'HALO',
                                 null,
                                 'GOM_CREATE_NEW_RECORD',
                                 4,
                                 'Unexpected Error in GOM_CREATE_NEW_RECORD: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
end gom_create_new_record;
/

