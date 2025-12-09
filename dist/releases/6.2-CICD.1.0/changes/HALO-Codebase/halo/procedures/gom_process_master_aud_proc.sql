-- liquibase formatted sql
-- changeset HALO:1764246512784 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_master_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_master_aud_proc.sql:null:2b4e4c02834e3acf849fd3e0393049e48e8210b7:create

create or replace procedure halo.gom_process_master_aud_proc (
    p_master_id in number default null
) is
   ------------------------------------------------
   -- Purpose:            Writes pending audit records to the shared audit log for GOM_PROCESS_MASTER
   -- Input/Output:       p_master_id => ID of the record being audited. Default is null which will process pending audit entries for all records
   -- Version:            3.0,
   -- Changes:            1.0, 2019-06-10 Created (PSP)
   --                     2.0, 2019-07-01 Audit process call updated for the Notes field (PSP)
   --                     3.0, 2019-08-06 MASTER_URL, MASTER_SNIPPETS added (PSP)
   --                     4.0, 2020-01-24 p_master_id parameter added (PSP)  [HALO Patch 2.1.1 / CSSERVICE-21896]
   --                     5.0, 2020-03-29 PSP: removed master_territory_id (replaced by cross table due to HALO 2.2)
   --                     6.0, 2022-02-04 PSP: Added limit to max rows to process per iteration
   --                     7.0, 2022-08-04 PSP: Added support for old-values https://insife.atlassian.net/browse/HLP-1904
   --                     8.0, 2023-10-19 JD, Added context filter for multi-tenancy
   --        9.0  2024-07-29 CSP: Added column LOCAL_LANGUAGE_CODE to procedure.
   --       10.0, 2024-09-18 AJ: Added colum SOURCE_SYSTEM_REF to procedure.
   --                    11.0, 2024-11-28 HLP-10294 reset the deleting flag
   ------------------------------------------------
    old_row        gom_process_master_temp_audit%rowtype;
    new_row        gom_process_master_temp_audit%rowtype;
    deleting       number := 0;
    record_version number;
    tempval        varchar2(4000 char);
    tempvalold     varchar2(4000 char);
    cursor audit_recs is
      -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record)
    select distinct
        audit_seq
    from
        gom_process_master_temp_audit
    where
        master_id = p_master_id
        or p_master_id is null
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        and rownum < 10000       /* limit processing to 10.000 records per iteration */
    order by
        audit_seq asc;

begin
   -- Loop through each unprocessed dataset (old and new values)
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_process_master_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_process_master_temp_audit
            where
                    audit_seq = recs.audit_seq
                and old_new = 'NEW';

         -- New record found so NOT deleting
            deleting := 0;
        exception
            when no_data_found then
                deleting := 1;
        end;

        if deleting = 0 then                                                                                                                                                      -- Updating or inserting
            record_version := gom_current_record_version(new_row.master_id) + 1;
            begin
                select
                    wf_name
                into tempval
                from
                    gom_wf
                where
                    wf_id = new_row.master_wf_id;

            exception
                when others then
                    tempval := new_row.master_wf_id;
            end;

            begin
                select
                    wf_name
                into tempvalold
                from
                    gom_wf
                where
                    wf_id = old_row.master_wf_id;

            exception
                when others then
                    tempvalold := old_row.master_wf_id;
            end;

            if nvl(old_row.master_wf_id, -1) <> nvl(new_row.master_wf_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record workflow', tempval, new_row.master_id,
                                   record_version, tempvalold);
            end if;

            begin
                select
                    process
                into tempval
                from
                    view_processes
                where
                    process_id = new_row.master_coreprocess;

            exception
                when others then
                    tempval := new_row.master_coreprocess;
            end;

            begin
                select
                    process
                into tempvalold
                from
                    view_processes
                where
                    process_id = old_row.master_coreprocess;

            exception
                when others then
                    tempvalold := old_row.master_coreprocess;
            end;

            if nvl(old_row.master_coreprocess, -1) <> nvl(new_row.master_coreprocess, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record core process', tempval, new_row.master_id
                ,
                                   record_version, tempvalold);
            end if;

            if nvl(old_row.master_parent_id, -1) <> nvl(new_row.master_parent_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record parent record', new_row.master_parent_id
                , new_row.master_id,
                                   record_version, old_row.master_parent_id);
            end if;

            if nvl(old_row.current_revision, -1) <> nvl(new_row.current_revision, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Revision Current (Revision '
                                                                                || new_row.revision
                                                                                || ')',
                                   case new_row.current_revision
                                       when 1 then
                                           '[Current]'
                                       else
                                           '[Non-current]'
                                   end, new_row.master_id,
                                   record_version,
                                   case old_row.current_revision
                                       when 1 then
                                           '[Current]'
                                       else
                                           '[Non-current]'
                                   end
                );
            end if;

            if nvl(old_row.master_approved_revision, -1) <> nvl(new_row.master_approved_revision, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Revision Approved (Revision '
                                                                                || new_row.revision
                                                                                || ')',
                                   case new_row.master_approved_revision
                                       when 1 then
                                           'Yes'
                                       else
                                           'No'
                                   end, new_row.master_id,
                                   record_version, old_row.master_approved_revision);
            end if;

            if nvl(old_row.master_user_id, -1) <> nvl(new_row.master_user_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record User ID', new_row.master_user_id, new_row.master_id
                ,
                                   record_version, old_row.master_user_id);
            end if;

            begin
                select
                    master_title
                into tempval
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = new_row.master_orgentity_dest_id;

            exception
                when others then
                    tempval := new_row.master_orgentity_dest_id;
            end;

            begin
                select
                    master_title
                into tempvalold
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = old_row.master_orgentity_dest_id;

            exception
                when others then
                    tempvalold := old_row.master_orgentity_dest_id;
            end;

            if nvl(old_row.master_orgentity_dest_id, -1) <> nvl(new_row.master_orgentity_dest_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Destination', tempval, new_row.master_id
                ,
                                   record_version, tempvalold);
            end if;

            if nvl(old_row.master_id, -1) <> nvl(new_row.master_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record ID', new_row.master_id, new_row.master_id
                ,
                                   record_version, old_row.master_id);
            end if;

            if nvl(old_row.revision, -1) <> nvl(new_row.revision, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record revision', new_row.revision, new_row.master_id
                ,
                                   record_version, old_row.revision);
            end if;

            if nvl(old_row.master_title, -1) <> nvl(new_row.master_title, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Title', new_row.master_title, new_row.master_id
                ,
                                   record_version, old_row.master_title);
            end if;

            begin
                select
                    master_title
                into tempval
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = new_row.master_orgentity_id;

            exception
                when others then
                    tempval := new_row.master_orgentity_id;
            end;

            begin
                select
                    master_title
                into tempvalold
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = old_row.master_orgentity_id;

            exception
                when others then
                    tempvalold := old_row.master_orgentity_id;
            end;

            if nvl(old_row.master_orgentity_id, -1) <> nvl(new_row.master_orgentity_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Org. Entity', tempval, new_row.master_id
                ,
                                   record_version, tempvalold);
            end if;

            begin
                select
                    master_title
                into tempval
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = new_row.master_product_id;

            exception
                when others then
                    tempval := new_row.master_product_id;
            end;

            begin
                select
                    master_title
                into tempvalold
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = old_row.master_product_id;

            exception
                when others then
                    tempvalold := old_row.master_product_id;
            end;

            if nvl(old_row.master_product_id, -1) <> nvl(new_row.master_product_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Product', tempval, new_row.master_id,
                                   record_version, tempvalold);
            end if;

            begin
                select
                    master_title
                into tempval
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = new_row.master_study_id;

            exception
                when others then
                    tempval := new_row.master_study_id;
            end;

            begin
                select
                    master_title
                into tempvalold
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = old_row.master_study_id;

            exception
                when others then
                    tempvalold := old_row.master_study_id;
            end;

            if nvl(old_row.master_study_id, -1) <> nvl(new_row.master_study_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Study', tempval, new_row.master_id,
                                   record_version, tempvalold);
            end if;

            if nvl(old_row.master_description, -1) <> nvl(new_row.master_description, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Description', new_row.master_description
                , new_row.master_id,
                                   record_version, old_row.master_description);
            end if;

            begin
                select
                    type
                into tempval
                from
                    view_master_types
                where
                    type_id = new_row.master_type;

            exception
                when others then
                    tempval := new_row.master_type;
            end;

            begin
                select
                    type
                into tempvalold
                from
                    view_master_types
                where
                    type_id = old_row.master_type;

            exception
                when others then
                    tempvalold := old_row.master_type;
            end;

            if nvl(old_row.master_type, -1) <> nvl(new_row.master_type, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record Type', tempval, new_row.master_id,
                                   record_version, tempvalold);
            end if;

            if nvl(old_row.master_duedate, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.master_duedate, to_date('01-jan-1900'
            , 'dd-mon-yyyy')) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'Master Record Due Date',
                                   to_char(new_row.master_duedate, 'dd-mon-yyyy'),
                                   new_row.master_id,
                                   record_version,
                                   old_row.master_duedate);
            end if;

            if nvl(old_row.master_url, -1) <> nvl(new_row.master_url, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Record - URL', new_row.master_url, new_row.master_id
                ,
                                   record_version, old_row.master_url);
            end if;

            begin
                select
                    master_title
                into tempval
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = new_row.master_snippets;

            exception
                when others then
                    tempval := new_row.master_snippets;
            end;

            begin
                select
                    master_title
                into tempvalold
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = old_row.master_snippets;

            exception
                when others then
                    tempvalold := old_row.master_snippets;
            end;

            if nvl(old_row.master_snippets, -1) <> nvl(new_row.master_snippets, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master Document Snippets', tempval, new_row.master_id
                ,
                                   record_version, tempvalold);
            end if;

            if nvl(old_row.master_deactivated, -1) <> nvl(new_row.master_deactivated, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Master De-activated (Revision '
                                                                                || new_row.revision
                                                                                || ')',
                                   case
                                       when new_row.master_deactivated = 1 then
                                           'Yes'
                                       else
                                           'No'
                                   end, new_row.master_id,
                                   record_version,
                                   case
                                       when old_row.master_deactivated = 1 then
                                           'Yes'
                                       else
                                           'No'
                                   end
                );
            end if;

            if nvl(old_row.master_priority, -1) <> nvl(new_row.master_priority, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Priority', new_row.master_priority, new_row.master_id
                ,
                                   record_version, old_row.master_priority);
            end if;

         --       if nvl(OLD_ROW.SOURCE_ID, -1) <> nvl(NEW_ROW.SOURCE_ID, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'Source ID', NEW_ROW.SOURCE_ID, NEW_ROW.MASTER_ID, record_version, OLD_ROW.SOURCE_ID);  end if;
            if nvl(old_row.local_language_code, -1) <> nvl(new_row.local_language_code, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Local Language Code', new_row.local_language_code, new_row.master_id
                ,
                                   record_version, old_row.local_language_code);
            end if;

            if nvl(old_row.source_system_ref, -1) <> nvl(new_row.source_system_ref, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Source System Ref', new_row.source_system_ref, new_row.master_id
                ,
                                   record_version, old_row.source_system_ref);
            end if;

        elsif deleting = 1 then
            record_version := gom_current_record_version(old_row.master_id) + 1;
            if old_row.master_wf_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record workflow', old_row.master_wf_id, old_row.master_id
                ,
                                   record_version, '[Deleted]');

            end if;

            if old_row.master_coreprocess is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record core process', old_row.master_coreprocess
                , old_row.master_id,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_parent_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record parent record', old_row.master_parent_id
                , new_row.master_id,
                                   record_version, '[Deleted]');
            end if;

            if old_row.current_revision is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Revision Current ('
                                                                                || old_row.revision
                                                                                || ')', old_row.current_revision, old_row.master_id,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_approved_revision is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Revision Approved ('
                                                                                || old_row.revision
                                                                                || ')', old_row.master_approved_revision, old_row.master_id
                                                                                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_user_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record User ID', old_row.master_user_id, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_orgentity_dest_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Destination', old_row.master_orgentity_dest_id
                , old_row.master_id,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record ID', old_row.master_id, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.revision is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record revision', old_row.revision, old_row.revision
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_orgentity_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Org. Entity', old_row.master_orgentity_id
                , old_row.master_id,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_title is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Title', old_row.master_title, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_product_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Product', old_row.master_product_id, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_study_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Study', old_row.master_study_id, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_description is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Description', old_row.master_description
                , old_row.master_id,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_notes is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record - Notes', old_row.master_notes, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_type is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Type', old_row.master_type, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_duedate is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record Due Date', old_row.master_duedate, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_url is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Record - URL', old_row.master_url, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_snippets is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master Document Snippets', old_row.master_snippets, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_deactivated is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Master De-activated', old_row.master_deactivated, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.master_priority is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Priority', old_row.master_priority, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

            if old_row.local_language_code is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Local Language Code', old_row.local_language_code, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

         --    if OLD_ROW.SOURCE_ID is not null then GOM_AUDIT_CHAR_ADD(old_row.audit_user, old_row.audit_timestamp, 'Source ID', OLD_ROW.SOURCE_ID, OLD_ROW.MASTER_ID, record_version, '[Deleted]'); end if;
            if old_row.source_system_ref is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Source System Ref ', old_row.source_system_ref, old_row.master_id
                ,
                                   record_version, '[Deleted]');
            end if;

        end if;

      -- Clear temp audit record after moving data into the audit log
        delete from gom_process_master_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

