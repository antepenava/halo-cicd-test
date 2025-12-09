-- liquibase formatted sql
-- changeset HALO:1764246512121 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_crossref_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_crossref_aud_proc.sql:null:07b19ba7df6c7f4bbf2f1bdab1ba4c96091709ed:create

create or replace procedure halo.gom_process_crossref_aud_proc (
    p_master_id in number default null
) is
   ------------------------------------------------
   -- Purpose:            Writes pending audit records to the shared audit log for master cross-tables
   -- Input/Output:       p_master_id: ID of the record to audit
   -- Version:            1.0
   -- Changes:            1.0 2019-09-03, Created (PSP)
   --                     2.0, 2020-01-24 p_master_id parameter added (PSP). Custom columns added to the scope of the audit log [HALO Patch 2.1.1 / CSSERVICE-21896]
   --                     3.0, 2020-02-21, PSP Updated due to 2.2. Support for CHILD_SEQUENCE_NO added
   --                     4.0, 2022-08-04 PSP: Added support for old-values https://insife.atlassian.net/browse/HLP-1904
   --                     5.0, 2022-11-27 PSP: Updated page ID to be dynamic instead of hardcoded to page 128 https://insife.atlassian.net/browse/HLP-2960
   --                     6.0, 2023-10-19 JD, Added context filter for multi-tenancy
   --                     7.0, 2024-11-28 HLP-10294 reset the deleting flag
   ------------------------------------------------
    old_row          gom_process_crossref_temp_audit%rowtype;
    new_row          gom_process_crossref_temp_audit%rowtype;
    deleting         number := 0;
    record_version   number;
   --field_label        APEX_APPLICATION_PAGE_ITEMS.LABEL%TYPE;
   --field_type         APEX_APPLICATION_PAGE_ITEMS.DISPLAY_AS_CODE%TYPE;
   --list_of_value      APEX_APPLICATION_PAGE_ITEMS.LOV_NAMED_LOV%TYPE;
   --application_id     NUMBER;
    decode_value     varchar2(4000);
    decode_label     varchar2(4000);
    decode_value_old varchar2(4000);
    l_child_label    varchar2(1000);
    cursor audit_recs is
      -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record)
    select distinct
        audit_seq
    from
        gom_process_crossref_temp_audit
    where
            master_id = nvl(p_master_id, master_id)
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        audit_seq asc;

begin
   -- Loop through each unprocessed dataset (old and new values)
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_process_crossref_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_process_crossref_temp_audit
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
                    ' ['
                    || child_char255_1
                    || '] '
                into l_child_label
                from
                    gom_process_child
                where
                        child_current_revision = 1
                    and child_sequence_no = new_row.child_sequence_no;

            exception
                when no_data_found then
                    l_child_label := '';
            end;

            if nvl(old_row.study_list, -1) <> nvl(new_row.study_list, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'STUDY_LIST',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.study_list,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.study_list,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.product_list, -1) <> nvl(new_row.study_list, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'STUDY_LIST',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.study_list,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.study_list,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.territory_list, -1) <> nvl(new_row.territory_list, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'TERRITORY_LIST',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.territory_list,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.territory_list,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentity_list, -1) <> nvl(new_row.orgentity_list, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'ORGENTITY_LIST',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.orgentity_list,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.orgentity_list,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.custom_1, -1) <> nvl(new_row.custom_1, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'CUSTOM_1',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.custom_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.custom_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.custom_2, -1) <> nvl(new_row.custom_2, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'CUSTOM_2',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.custom_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.custom_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.custom_3, -1) <> nvl(new_row.custom_3, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'CUSTOM_3',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.custom_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.custom_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.custom_4, -1) <> nvl(new_row.custom_4, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'CUSTOM_4',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.custom_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.custom_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.custom_5, -1) <> nvl(new_row.custom_5, -1) then
                get_audit_values(
                    p_interactive_grid => 1,
                    p_source_name      => 'CUSTOM_5',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.custom_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.master_id,
                    p_value_old        => old_row.custom_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Page '
                                                                                || new_row.page_id
                                                                                || ' ('
                                                                                || new_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, decode_value, new_row.master_id,
                                   record_version, decode_value_old);

            end if;
      -----------------------------------
        elsif deleting = 1 then
            record_version := gom_current_record_version(old_row.master_id) + 1;
            begin
                select
                    ' ['
                    || child_char255_1
                    || '] '
                into l_child_label
                from
                    gom_process_child
                where
                        child_current_revision = 1
                    and child_sequence_no = old_row.child_sequence_no;

            exception
                when no_data_found then
                    l_child_label := '';
            end;

            if old_row.study_list is not null then
                get_audit_label(
                    p_source_name      => 'STUDY_LIST',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.study_list, old_row.master_id
                                                                                ,
                                   record_version, '[Deleted');

            end if;

            if old_row.product_list is not null then
                get_audit_label(
                    p_source_name      => 'PRODUCT_LIST',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.product_list, old_row.master_id
                                                                                ,
                                   record_version, '[Deleted');

            end if;

            if old_row.orgentity_list is not null then
                get_audit_label(
                    p_source_name      => 'ORGENTITY_LIST',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.orgentity_list, old_row.master_id
                                                                                ,
                                   record_version, '[Deleted');

            end if;

            if old_row.territory_list is not null then
                get_audit_label(
                    p_source_name      => 'TERRITORY_LIST',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.territory_list, old_row.master_id
                                                                                ,
                                   record_version, '[Deleted');

            end if;

            if old_row.custom_1 is not null then
                get_audit_label(
                    p_source_name      => 'CUSTOM_1',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.custom_1, old_row.master_id,
                                   record_version, '[Deleted');

            end if;

            if old_row.custom_2 is not null then
                get_audit_label(
                    p_source_name      => 'CUSTOM_2',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.custom_2, old_row.master_id,
                                   record_version, '[Deleted');

            end if;

            if old_row.custom_3 is not null then
                get_audit_label(
                    p_source_name      => 'CUSTOM_3',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.custom_3, old_row.master_id,
                                   record_version, '[Deleted');

            end if;

            if old_row.custom_4 is not null then
                get_audit_label(
                    p_source_name      => 'CUSTOM_4',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.custom_4, old_row.master_id,
                                   record_version, '[Deleted');

            end if;

            if old_row.custom_5 is not null then
                get_audit_label(
                    p_source_name      => 'CUSTOM_5',
                    p_page_id          => old_row.page_id,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Page '
                                                                                || old_row.page_id
                                                                                || ' ('
                                                                                || old_row.crossref_id
                                                                                || ') '
                                                                                || l_child_label
                                                                                || decode_label, old_row.custom_5, old_row.master_id,
                                   record_version, '[Deleted');

            end if;

        end if;

      -- Clear temp audit record after moving data into the audit log
        delete from gom_process_crossref_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

