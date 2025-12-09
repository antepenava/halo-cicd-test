-- liquibase formatted sql
-- changeset HALO:1764246511371 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_child_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_child_aud_proc.sql:null:613eb91a37c9caaaedccddfdbf38292e2b8c325d:create

create or replace procedure halo.gom_process_child_aud_proc (
    p_master_id in number default null
) is
   ------------------------------------------------
   -- Purpose:            Writes pending audit records to the shared audit log for child forms
   -- Input/Output:       p_master_id: ID of the record to audit. Default is null which will process all records with pending audit log entries.
   -- Version:            1.0
   -- Changes:            1.0 2019-06-10, Created (PSP)
   --                     2.0, 2020-01-24 p_master_id parameter added (PSP)  [HALO Patch 2.1.1 / CSSERVICE-21896]
   --                     3.0, 2020-02-21 PSP, Added support for child_sequence_no (adding the child label (child_char255_1) to the audit log entry label to distinguish multiple rows in the same child page form)
   --                     4.0, 2022-02-04 PSP: Added limit to max rows to process per iteration
   --                     5.0, 2022-08-04 PSP: Added support for old-values https://insife.atlassian.net/browse/HLP-1904
   --                     6.0, 2023-10-19 JD, Added context filter for multi-tenancy
   --                     7.0, 2024-11-28 HLP-10294 reset the deleting flag
   --                     8.0, 2025-02-04 AJ: HLP-10879 Added new columns CHILD_NUM_31 and CHILD_CHAR4000_11 
   ------------------------------------------------ and 
    old_row          gom_process_child_temp_audit%rowtype;
    new_row          gom_process_child_temp_audit%rowtype;
    deleting         number := 0;
    record_version   number;
   --application_id     NUMBER;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_child_label    varchar2(1000);
    cursor audit_recs is
      -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record)
    select distinct
        audit_seq
    from
        gom_process_child_temp_audit
    where
            child_id = nvl(p_master_id, child_id)
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        and rownum < 10000        /* limit processing to 10.000 records per iteration */
    order by
        audit_seq asc;

begin
   -- Loop through each unprocessed dataset (old and new values)
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_process_child_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_process_child_temp_audit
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
            record_version := gom_current_record_version(new_row.child_id) + 1;
            if new_row.child_sequence_no is not null then
                l_child_label := '[Child seq. no: '
                                 || new_row.child_sequence_no
                                 || '] ';
            end if;

         ------------------------------------

            if nvl(old_row.child_char255_1, -1) <> nvl(new_row.child_char255_1, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_1',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_2, -1) <> nvl(new_row.child_char255_2, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_2',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_3, -1) <> nvl(new_row.child_char255_3, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_3',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_4, -1) <> nvl(new_row.child_char255_4, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_4',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_5, -1) <> nvl(new_row.child_char255_5, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_5',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_6, -1) <> nvl(new_row.child_char255_6, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_6',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_6,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_7, -1) <> nvl(new_row.child_char255_7, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_7',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_7,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_8, -1) <> nvl(new_row.child_char255_8, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_8',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_8,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_9, -1) <> nvl(new_row.child_char255_9, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_9',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_9,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_10, -1) <> nvl(new_row.child_char255_10, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_10',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_10,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_10,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_11, -1) <> nvl(new_row.child_char255_11, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_11',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_11,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_12, -1) <> nvl(new_row.child_char255_12, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_12',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_12,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_13, -1) <> nvl(new_row.child_char255_13, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_13',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_13,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_13,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_14, -1) <> nvl(new_row.child_char255_14, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_14',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_14,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_14,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_15, -1) <> nvl(new_row.child_char255_15, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_15',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_15,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_15,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_16, -1) <> nvl(new_row.child_char255_16, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_16',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_16,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_16,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_17, -1) <> nvl(new_row.child_char255_17, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_17',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_17,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_17,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_18, -1) <> nvl(new_row.child_char255_18, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_18',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_18,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_18,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_19, -1) <> nvl(new_row.child_char255_19, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_19',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_19,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_19,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_20, -1) <> nvl(new_row.child_char255_20, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_20',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_20,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_20,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_21, -1) <> nvl(new_row.child_char255_21, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_21',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_21,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_21,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_22, -1) <> nvl(new_row.child_char255_22, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_22',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_22,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_22,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_23, -1) <> nvl(new_row.child_char255_23, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_23',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_23,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_23,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_24, -1) <> nvl(new_row.child_char255_24, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_24',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_24,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_24,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_25, -1) <> nvl(new_row.child_char255_25, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_25',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_25,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_25,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_26, -1) <> nvl(new_row.child_char255_26, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_26',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_26,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_26,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_27, -1) <> nvl(new_row.child_char255_27, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_27',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_27,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_27,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_28, -1) <> nvl(new_row.child_char255_28, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_28',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_28,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_28,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_29, -1) <> nvl(new_row.child_char255_29, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_29',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_29,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_29,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_30, -1) <> nvl(new_row.child_char255_30, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_30',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_30,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_30,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_31, -1) <> nvl(new_row.child_char255_31, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_31',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_31,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_31,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_32, -1) <> nvl(new_row.child_char255_32, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_32',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_32,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_32,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_33, -1) <> nvl(new_row.child_char255_33, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_33',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_33,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_33,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_34, -1) <> nvl(new_row.child_char255_34, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_34',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_34,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_34,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_35, -1) <> nvl(new_row.child_char255_35, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_35',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_35,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_35,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_36, -1) <> nvl(new_row.child_char255_36, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_36',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_36,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_36,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_37, -1) <> nvl(new_row.child_char255_37, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_37',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_37,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_37,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_38, -1) <> nvl(new_row.child_char255_38, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_38',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_38,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_38,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_39, -1) <> nvl(new_row.child_char255_39, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_39',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_39,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_39,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char255_40, -1) <> nvl(new_row.child_char255_40, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_40',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char255_40,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char255_40,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_1, -1) <> nvl(new_row.child_char4000_1, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_1',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_2, -1) <> nvl(new_row.child_char4000_2, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_2',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_3, -1) <> nvl(new_row.child_char4000_3, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_3',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_4, -1) <> nvl(new_row.child_char4000_4, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_4',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_5, -1) <> nvl(new_row.child_char4000_5, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_5',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_6, -1) <> nvl(new_row.child_char4000_6, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_6',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_6,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_7, -1) <> nvl(new_row.child_char4000_7, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_7',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_7,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_8, -1) <> nvl(new_row.child_char4000_8, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_8',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_8,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_9, -1) <> nvl(new_row.child_char4000_9, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_9',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_9,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_10, -1) <> nvl(new_row.child_char4000_10, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_10',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_10,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_10,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_char4000_11, -1) <> nvl(new_row.child_char4000_11, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_11',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_char4000_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_char4000_11,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_1, -1) <> nvl(new_row.child_num_1, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_1',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_2, -1) <> nvl(new_row.child_num_2, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_2',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_3, -1) <> nvl(new_row.child_num_3, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_3',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_4, -1) <> nvl(new_row.child_num_4, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_4',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_5, -1) <> nvl(new_row.child_num_5, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_5',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_6, -1) <> nvl(new_row.child_num_6, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_6',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_6,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_7, -1) <> nvl(new_row.child_num_7, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_7',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_7,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_8, -1) <> nvl(new_row.child_num_8, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_8',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_8,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_9, -1) <> nvl(new_row.child_num_9, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_9',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_9,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_10, -1) <> nvl(new_row.child_num_10, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_10',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_10,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_10,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_11, -1) <> nvl(new_row.child_num_11, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_11',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_11,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_12, -1) <> nvl(new_row.child_num_12, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_12',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_12,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_13, -1) <> nvl(new_row.child_num_13, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_13',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_13,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_13,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_14, -1) <> nvl(new_row.child_num_14, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_14',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_14,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_14,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_15, -1) <> nvl(new_row.child_num_15, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_15',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_15,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_15,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_16, -1) <> nvl(new_row.child_num_16, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_16',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_16,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_16,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_17, -1) <> nvl(new_row.child_num_17, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_17',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_17,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_17,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_18, -1) <> nvl(new_row.child_num_18, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_18',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_18,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_18,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_19, -1) <> nvl(new_row.child_num_19, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_19',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_19,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_19,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_20, -1) <> nvl(new_row.child_num_20, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_20',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_20,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_20,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_21, -1) <> nvl(new_row.child_num_21, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_21',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_21,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_21,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_22, -1) <> nvl(new_row.child_num_22, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_22',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_22,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_22,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_23, -1) <> nvl(new_row.child_num_23, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_23',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_23,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_23,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_24, -1) <> nvl(new_row.child_num_24, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_24',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_24,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_24,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_25, -1) <> nvl(new_row.child_num_25, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_25',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_25,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_25,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_26, -1) <> nvl(new_row.child_num_26, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_26',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_26,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_26,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_27, -1) <> nvl(new_row.child_num_27, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_27',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_27,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_27,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_28, -1) <> nvl(new_row.child_num_28, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_28',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_28,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_28,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_29, -1) <> nvl(new_row.child_num_29, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_29',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_29,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_29,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_30, -1) <> nvl(new_row.child_num_30, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_30',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_30,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_30,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_num_31, -1) <> nvl(new_row.child_num_31, -1) then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_31',
                    p_page_id          => new_row.page_id,
                    p_value            => new_row.child_num_31,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.child_id,
                    p_value_old        => old_row.child_num_31,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, l_child_label || decode_label, decode_value, new_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.child_date_1, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_1, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_1',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_1, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_1, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_2, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_2, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_2',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_2, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_2, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_3, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_3, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_3',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_3, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_3, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_4, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_4, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_4',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_4, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_4, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_5, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_5, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_5',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_5, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_5, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_6, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_6, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_6',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_6, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_6, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_7, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_7, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_7',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_7, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_7, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_8, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_8, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_8',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_8, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_8, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_9, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_9, to_date('01-jan-1900', 'dd-mon-yyyy'
            )) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_9',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_9, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_9, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_date_10, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.child_date_10, to_date('01-jan-1900',
            'dd-mon-yyyy')) then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_10',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_date_10, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_10, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_timestamp_1, to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) <> nvl(new_row.child_timestamp_1
            , to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_1',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_timestamp_1, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_1, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_timestamp_2, to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) <> nvl(new_row.child_timestamp_2
            , to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_2',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_timestamp_2, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_2, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_timestamp_3, to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) <> nvl(new_row.child_timestamp_3
            , to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_3',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_timestamp_3, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_3, 'dd-mon-yyyy'));

            end if;

            if nvl(old_row.child_timestamp_4, to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) <> nvl(new_row.child_timestamp_4
            , to_timestamp('01-jan-1900 00:00:00', 'dd-mon-yyyy hh24:mi:ss')) then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_4',
                    p_page_id     => new_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(new_row.child_timestamp_4, 'dd-mon-yyyy'),
                                   new_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_4, 'dd-mon-yyyy'));

            end if;
      -----------------------------------
        elsif deleting = 1 then
            record_version := gom_current_record_version(old_row.child_id) + 1;
            if new_row.child_sequence_no is not null then
                l_child_label := '[Child seq. no: '
                                 || old_row.child_sequence_no
                                 || '] ';
            end if;

            if old_row.child_char255_1 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_1',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_2 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_2',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_3 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_3',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_4 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_4',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_5 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_5',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_6 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_6',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_6,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_7 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_7',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_7,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_8 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_8',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_8,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_9 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_9',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_9,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_10 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_10',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_10,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_10,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_11 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_11',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_11,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_12 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_12',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_12,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_13 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_13',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_13,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_13,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_14 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_14',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_14,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_14,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_15 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_15',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_15,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_15,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_16 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_16',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_16,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_16,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_17 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_17',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_17,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_17,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_18 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_18',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_18,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_18,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_19 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_19',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_19,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_19,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_20 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_20',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_20,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_20,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_21 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_21',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_21,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_21,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_22 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_22',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_22,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_22,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_23 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_23',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_23,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_23,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_24 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_24',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_24,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_24,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_25 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_25',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_25,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_25,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_26 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_26',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_26,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_26,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_27 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_27',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_27,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_27,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_28 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_28',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_28,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_28,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_29 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_29',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_29,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_29,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_30 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_30',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_30,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_30,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_31 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_31',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_31,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_31,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_32 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_32',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_32,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_32,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_33 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_33',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_33,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_33,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_34 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_34',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_34,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_34,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_35 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_35',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_35,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_35,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_36 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_36',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_36,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_36,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_37 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_37',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_37,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_37,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_38 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_38',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_38,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_38,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_39 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_39',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_39,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_39,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char255_40 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR255_40',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char255_40,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char255_40,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_1 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_1',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_2 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_2',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_3 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_3',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_4 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_4',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_5 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_5',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_6 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_6',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_6,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_7 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_7',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_7,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_8 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_8',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_8,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_9 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_9',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_9,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_10 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_10',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_10,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_10,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_char4000_11 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_CHAR4000_11',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_char4000_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_char4000_11,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_1 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_1',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_2 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_2',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_2,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_3 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_3',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_3,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_4 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_4',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_4,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_5 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_5',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_5,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_6 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_6',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_6,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_7 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_7',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_7,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_8 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_8',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_8,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_9 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_9',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_9,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_10 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_10',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_10,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_10,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_11 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_11',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_11,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_12 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_12',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_12,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_13 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_13',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_13,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_13,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_14 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_14',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_14,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_14,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_15 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_15',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_15,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_15,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_16 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_16',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_16,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_16,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_17 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_17',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_17,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_17,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_18 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_18',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_18,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_18,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_19 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_19',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_19,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_19,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_20 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_20',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_20,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_20,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_21 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_21',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_21,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_21,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_22 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_22',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_22,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_22,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_23 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_23',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_23,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_23,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_24 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_24',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_24,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_24,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_25 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_25',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_25,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_25,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_26 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_26',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_26,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_26,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_27 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_27',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_27,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_27,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_28 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_28',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_28,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_28,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_29 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_29',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_29,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_29,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_30 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_30',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_30,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_30,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_num_31 is not null then
                get_audit_values(
                    p_source_name      => 'CHILD_NUM_31',
                    p_page_id          => old_row.page_id,
                    p_value            => old_row.child_num_31,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.child_id,
                    p_value_old        => old_row.child_num_31,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, l_child_label || decode_label, decode_value, old_row.child_id
                ,
                                   record_version, decode_value_old);

            end if;

            if old_row.child_date_1 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_1',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_1, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_1, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_2 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_2',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_2, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_2, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_3 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_3',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_3, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_3, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_4 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_4',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_4, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_4, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_5 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_5',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_5, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_5, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_6 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_6',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_6, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_6, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_7 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_7',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_7, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_7, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_8 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_8',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_8, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_8, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_9 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_9',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_9, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_9, 'dd-mon-yyyy'));

            end if;

            if old_row.child_date_10 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_DATE_10',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_date_10, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_date_10, 'dd-mon-yyyy'));

            end if;

            if old_row.child_timestamp_1 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_1',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_timestamp_1, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_1, 'dd-mon-yyyy'));

            end if;

            if old_row.child_timestamp_2 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_2',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_timestamp_2, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_2, 'dd-mon-yyyy'));

            end if;

            if old_row.child_timestamp_3 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_3',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_timestamp_3, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_3, 'dd-mon-yyyy'));

            end if;

            if old_row.child_timestamp_4 is not null then
                get_audit_label(
                    p_source_name => 'CHILD_TIMESTAMP_4',
                    p_page_id     => old_row.page_id,
                    p_label       => decode_label
                );

                gom_audit_char_add(old_row.audit_user,
                                   old_row.audit_timestamp,
                                   l_child_label || decode_label,
                                   to_char(old_row.child_timestamp_4, 'dd-mon-yyyy'),
                                   old_row.child_id,
                                   record_version,
                                   to_char(old_row.child_timestamp_4, 'dd-mon-yyyy'));

            end if;

        end if;

      -- Clear temp audit record after moving data into the audit log
        delete from gom_process_child_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;

   -- Call cross ref audit log
    gom_process_crossref_aud_proc(p_master_id);
end;
/

