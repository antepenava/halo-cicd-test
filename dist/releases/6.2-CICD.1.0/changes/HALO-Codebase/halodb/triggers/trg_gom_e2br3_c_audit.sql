-- liquibase formatted sql
-- changeset HALODB:1764329761834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_audit.sql:null:402bbb3b8f4ca991a092802f2b715d73606221cd:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_audit after
    insert or update or delete on halodb.gom_e2br3_c
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            if nvl(:old.c_1_1,
                   -1) <> nvl(:new.c_1_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_2,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.c_1_2,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_2',
                    p_page_id          => 600,
                    p_value            => :new.c_1_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_3,
                   -1) <> nvl(:new.c_1_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_3',
                    p_page_id          => 600,
                    p_value            => :new.c_1_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_3,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_4,
                   -1) <> nvl(:new.c_1_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_4',
                    p_page_id          => 600,
                    p_value            => :new.c_1_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_4,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_5,
                   -1) <> nvl(:new.c_1_5,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_5',
                    p_page_id          => 600,
                    p_value            => :new.c_1_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_5,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_6_1,
                   -1) <> nvl(:new.c_1_6_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_6_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_6_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_7,
                   -1) <> nvl(:new.c_1_7,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_7',
                    p_page_id          => 600,
                    p_value            => :new.c_1_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_7,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_8_1,
                   -1) <> nvl(:new.c_1_8_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_8_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_8_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_8_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_8_2,
                   -1) <> nvl(:new.c_1_8_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_8_2',
                    p_page_id          => 600,
                    p_value            => :new.c_1_8_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_8_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_9_1,
                   -1) <> nvl(:new.c_1_9_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_9_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_9_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_9_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_11_1,
                   -1) <> nvl(:new.c_1_11_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_11_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_11_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_11_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_11_2,
                   -1) <> nvl(:new.c_1_11_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_11_2',
                    p_page_id          => 600,
                    p_value            => :new.c_1_11_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_11_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_1,
                   -1) <> nvl(:new.c_3_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_1',
                    p_page_id          => 600,
                    p_value            => :new.c_3_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_2,
                   -1) <> nvl(:new.c_3_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_2',
                    p_page_id          => 600,
                    p_value            => :new.c_3_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_3_1,
                   -1) <> nvl(:new.c_3_3_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_1',
                    p_page_id          => 600,
                    p_value            => :new.c_3_3_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_3_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_3_2,
                   -1) <> nvl(:new.c_3_3_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_2',
                    p_page_id          => 600,
                    p_value            => :new.c_3_3_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_3_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_3_3,
                   -1) <> nvl(:new.c_3_3_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_3',
                    p_page_id          => 600,
                    p_value            => :new.c_3_3_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_3_3,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_3_4,
                   -1) <> nvl(:new.c_3_3_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_4',
                    p_page_id          => 600,
                    p_value            => :new.c_3_3_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_3_4,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_3_5,
                   -1) <> nvl(:new.c_3_3_5,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_5',
                    p_page_id          => 600,
                    p_value            => :new.c_3_3_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_3_5,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_1,
                   -1) <> nvl(:new.c_3_4_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_1',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_2,
                   -1) <> nvl(:new.c_3_4_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_2',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_3,
                   -1) <> nvl(:new.c_3_4_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_3',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_3,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_4,
                   -1) <> nvl(:new.c_3_4_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_4',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_4,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_5,
                   -1) <> nvl(:new.c_3_4_5,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_5',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_5,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_6,
                   -1) <> nvl(:new.c_3_4_6,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_6',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_6,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_7,
                   -1) <> nvl(:new.c_3_4_7,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_7',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_7,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_4_8,
                   -1) <> nvl(:new.c_3_4_8,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_8',
                    p_page_id          => 600,
                    p_value            => :new.c_3_4_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_4_8,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_5_2,
                   -1) <> nvl(:new.c_5_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_5_2',
                    p_page_id          => 600,
                    p_value            => :new.c_5_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_5_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_5_3,
                   -1) <> nvl(:new.c_5_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_5_3',
                    p_page_id          => 600,
                    p_value            => :new.c_5_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_5_3,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_5_4,
                   -1) <> nvl(:new.c_5_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_5_4',
                    p_page_id          => 600,
                    p_value            => :new.c_5_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_5_4,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_6_1_r_1,
                   -1) <> nvl(:new.c_1_6_1_r_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_6_1_r_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_6_1_r_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.unblinded_case,
                   -1) <> nvl(:new.unblinded_case,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDED_CASE',
                    p_page_id          => 600,
                    p_value            => :new.unblinded_case,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unblinded_case,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.unblinded_data,
                   -1) <> nvl(:new.unblinded_data,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDED_DATA',
                    p_page_id          => 600,
                    p_value            => :new.unblinded_data,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unblinded_data,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.invalid_case,
                   -1) <> nvl(:new.invalid_case,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'INVALID_CASE',
                    p_page_id          => 600,
                    p_value            => :new.invalid_case,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.invalid_case,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.category,
                   -1) <> nvl(:new.category,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'CATEGORY',
                    p_page_id          => 600,
                    p_value            => :new.category,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.category,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_3_1_kr_1,
                   -1) <> nvl(:new.c_3_1_kr_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_3_1_KR_1',
                    p_page_id          => 600,
                    p_value            => :new.c_3_1_kr_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_3_1_kr_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_5_4_kr_1,
                   -1) <> nvl(:new.c_5_4_kr_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_5_4_KR_1',
                    p_page_id          => 600,
                    p_value            => :new.c_5_4_kr_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_5_4_kr_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.batch_number,
                   -1) <> nvl(:new.batch_number,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'BATCH_NUMBER',
                    p_page_id          => 600,
                    p_value            => :new.batch_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.batch_number,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.batch_date,
                   -1) <> nvl(:new.batch_date,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'BATCH_DATE',
                    p_page_id          => 600,
                    p_value            => :new.batch_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.batch_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.sender_identifier,
                   -1) <> nvl(:new.sender_identifier,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_IDENTIFIER',
                    p_page_id          => 600,
                    p_value            => :new.sender_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sender_identifier,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.receiver_identifier,
                   -1) <> nvl(:new.receiver_identifier,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'RECEIVER_IDENTIFIER',
                    p_page_id          => 600,
                    p_value            => :new.receiver_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.receiver_identifier,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.seq_num,
                   -1) <> nvl(:new.seq_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 600,
                    p_value            => :new.seq_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seq_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.message_number,
                   -1) <> nvl(:new.message_number,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'MESSAGE_NUMBER',
                    p_page_id          => 600,
                    p_value            => :new.message_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.message_number,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fupermissionreporter,
                   -1) <> nvl(:new.fupermissionreporter,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FUPERMISSIONREPORTER',
                    p_page_id          => 600,
                    p_value            => :new.fupermissionreporter,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fupermissionreporter,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fupermissiongp,
                   -1) <> nvl(:new.fupermissiongp,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FUPERMISSIONGP',
                    p_page_id          => 600,
                    p_value            => :new.fupermissiongp,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fupermissiongp,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reportedtohcp,
                   -1) <> nvl(:new.reportedtohcp,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORTEDTOHCP',
                    p_page_id          => 600,
                    p_value            => :new.reportedtohcp,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reportedtohcp,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.hcpreported,
                   -1) <> nvl(:new.hcpreported,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'HCPREPORTED',
                    p_page_id          => 600,
                    p_value            => :new.hcpreported,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hcpreported,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.ackpermissionhcp,
                   -1) <> nvl(:new.ackpermissionhcp,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'ACKPERMISSIONHCP',
                    p_page_id          => 600,
                    p_value            => :new.ackpermissionhcp,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ackpermissionhcp,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.otherdrugs,
                   -1) <> nvl(:new.otherdrugs,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'OTHERDRUGS',
                    p_page_id          => 600,
                    p_value            => :new.otherdrugs,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.otherdrugs,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_cn_1,
                   -1) <> nvl(:new.c_1_cn_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_CN_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_cn_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_cn_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_cn_2,
                   -1) <> nvl(:new.c_1_cn_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_CN_2',
                    p_page_id          => 600,
                    p_value            => :new.c_1_cn_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_cn_2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_cn_3,
                   -1) <> nvl(:new.c_1_cn_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_CN_3',
                    p_page_id          => 600,
                    p_value            => :new.c_1_cn_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_cn_3,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.study_arm,
                   -1) <> nvl(:new.study_arm,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_ARM',
                    p_page_id          => 600,
                    p_value            => :new.study_arm,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.study_arm,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.study_center,
                   -1) <> nvl(:new.study_center,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_CENTER',
                    p_page_id          => 600,
                    p_value            => :new.study_center,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.study_center,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.study_protocol_num,
                   -1) <> nvl(:new.study_protocol_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_PROTOCOL_NUM',
                    p_page_id          => 600,
                    p_value            => :new.study_protocol_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.study_protocol_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.safety_received_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.safety_received_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'SAFETY_RECEIVED_DATE',
                    p_page_id          => 600,
                    p_value            => :new.safety_received_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.safety_received_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.causality_assessment,
                   -1) <> nvl(:new.causality_assessment,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'CAUSALITY_ASSESSMENT',
                    p_page_id          => 600,
                    p_value            => :new.causality_assessment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.causality_assessment,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.study_type_other_id,
                   -1) <> nvl(:new.study_type_other_id,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_TYPE_OTHER_ID',
                    p_page_id          => 600,
                    p_value            => :new.study_type_other_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.study_type_other_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_11_2_local,
                   -1) <> nvl(:new.c_1_11_2_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_1_11_2_LOCAL',
                    p_page_id          => 600,
                    p_value            => :new.c_1_11_2_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_11_2_local,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_5_2_local,
                   -1) <> nvl(:new.c_5_2_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_5_2_LOCAL',
                    p_page_id          => 600,
                    p_value            => :new.c_5_2_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_5_2_local,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fda_c_1_12,
                   -1) <> nvl(:new.fda_c_1_12,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_1_12',
                    p_page_id          => 600,
                    p_value            => :new.fda_c_1_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fda_c_1_12,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fda_c_1_7_1,
                   -1) <> nvl(:new.fda_c_1_7_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_1_7_1',
                    p_page_id          => 600,
                    p_value            => :new.fda_c_1_7_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fda_c_1_7_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fda_c_5_5a,
                   -1) <> nvl(:new.fda_c_5_5a,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_5_5A',
                    p_page_id          => 600,
                    p_value            => :new.fda_c_5_5a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fda_c_5_5a,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fda_c_5_5b,
                   -1) <> nvl(:new.fda_c_5_5b,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_5_5B',
                    p_page_id          => 600,
                    p_value            => :new.fda_c_5_5b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fda_c_5_5b,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fda_c_5_6_r,
                   -1) <> nvl(:new.fda_c_5_6_r,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_5_6_R',
                    p_page_id          => 600,
                    p_value            => :new.fda_c_5_6_r,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fda_c_5_6_r,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.icsr_unblinded_by_user,
                   -1) <> nvl(:new.icsr_unblinded_by_user,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'ICSR_UNBLINDED_BY_USER',
                    p_page_id          => 600,
                    p_value            => :new.icsr_unblinded_by_user,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.icsr_unblinded_by_user,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.unblinding_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.unblinding_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDING_DATE',
                    p_page_id          => 600,
                    p_value            => :new.unblinding_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unblinding_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.unblinding_reason,
                   -1) <> nvl(:new.unblinding_reason,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDING_REASON',
                    p_page_id          => 600,
                    p_value            => :new.unblinding_reason,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unblinding_reason,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.unblinding_comment,
                   -1) <> nvl(:new.unblinding_comment,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDING_COMMENT',
                    p_page_id          => 600,
                    p_value            => :new.unblinding_comment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unblinding_comment,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_nca_eudamed_num,
                   -1) <> nvl(:new.dev_nca_eudamed_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_EUDAMED_NUM',
                    p_page_id          => 600,
                    p_value            => :new.dev_nca_eudamed_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_nca_eudamed_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_nca_name,
                   -1) <> nvl(:new.dev_nca_name,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_NAME',
                    p_page_id          => 600,
                    p_value            => :new.dev_nca_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_nca_name,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_nca_address,
                   -1) <> nvl(:new.dev_nca_address,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_ADDRESS',
                    p_page_id          => 600,
                    p_value            => :new.dev_nca_address,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_nca_address,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_nca_ref_num,
                   -1) <> nvl(:new.dev_nca_ref_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_REF_NUM',
                    p_page_id          => 600,
                    p_value            => :new.dev_nca_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_nca_ref_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_eudamed_ref_num,
                   -1) <> nvl(:new.dev_eudamed_ref_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_EUDAMED_REF_NUM',
                    p_page_id          => 600,
                    p_value            => :new.dev_eudamed_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_eudamed_ref_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_fcsa_mfr_internal_num,
                   -1) <> nvl(:new.dev_fcsa_mfr_internal_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FCSA_MFR_INTERNAL_NUM',
                    p_page_id          => 600,
                    p_value            => :new.dev_fcsa_mfr_internal_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_fcsa_mfr_internal_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_fsca_incident_ref_num,
                   -1) <> nvl(:new.dev_fsca_incident_ref_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FSCA_INCIDENT_REF_NUM',
                    p_page_id          => 600,
                    p_value            => :new.dev_fsca_incident_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_fsca_incident_ref_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_fsca_nca_coordinating,
                   -1) <> nvl(:new.dev_fsca_nca_coordinating,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FSCA_NCA_COORDINATING',
                    p_page_id          => 600,
                    p_value            => :new.dev_fsca_nca_coordinating,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_fsca_nca_coordinating,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_trend_other_nca_recpt,
                   -1) <> nvl(:new.dev_trend_other_nca_recpt,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_TREND_OTHER_NCA_RECPT',
                    p_page_id          => 600,
                    p_value            => :new.dev_trend_other_nca_recpt,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_trend_other_nca_recpt,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_report_next_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.dev_report_next_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_REPORT_NEXT_DATE',
                    p_page_id          => 600,
                    p_value            => :new.dev_report_next_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_report_next_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_report_type,
                   -1) <> nvl(:new.dev_report_type,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_REPORT_TYPE',
                    p_page_id          => 600,
                    p_value            => :new.dev_report_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_report_type,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.c_1_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_3',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_3,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_4',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_4,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_5',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_5,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_6_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_6_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_7',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_7,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_8_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_8_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_8_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_8_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_8_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_8_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_9_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_9_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_9_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_11_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_11_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_11_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_11_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_11_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_11_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_3_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_3_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_3_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_3_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_3_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_3',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_3_3,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_3_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_4',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_3_4,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_3_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_3_5',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_3_5,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_3',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_3,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_4',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_4,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_5',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_5,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_6',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_6,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_7',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_7,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_4_8 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_4_8',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_4_8,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_5_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_5_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_5_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_5_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_5_3',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_5_3,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_5_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_5_4',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_5_4,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_6_1_r_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_6_1_r_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.unblinded_case is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDED_CASE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unblinded_case,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.unblinded_data is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDED_DATA',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unblinded_data,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.invalid_case is not null then
                halo.get_audit_values(
                    p_source_name      => 'INVALID_CASE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.invalid_case,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.category is not null then
                halo.get_audit_values(
                    p_source_name      => 'CATEGORY',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.category,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_3_1_kr_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_3_1_KR_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_3_1_kr_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_5_4_kr_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_5_4_KR_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_5_4_kr_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.batch_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'BATCH_NUMBER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.batch_number,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.batch_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'BATCH_DATE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.batch_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.sender_identifier is not null then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_IDENTIFIER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sender_identifier,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.receiver_identifier is not null then
                halo.get_audit_values(
                    p_source_name      => 'RECEIVER_IDENTIFIER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.receiver_identifier,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.seq_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seq_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.message_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'MESSAGE_NUMBER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.message_number,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fupermissionreporter is not null then
                halo.get_audit_values(
                    p_source_name      => 'FUPERMISSIONREPORTER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fupermissionreporter,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fupermissiongp is not null then
                halo.get_audit_values(
                    p_source_name      => 'FUPERMISSIONGP',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fupermissiongp,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reportedtohcp is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTEDTOHCP',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reportedtohcp,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.hcpreported is not null then
                halo.get_audit_values(
                    p_source_name      => 'HCPREPORTED',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hcpreported,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.ackpermissionhcp is not null then
                halo.get_audit_values(
                    p_source_name      => 'ACKPERMISSIONHCP',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ackpermissionhcp,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.otherdrugs is not null then
                halo.get_audit_values(
                    p_source_name      => 'OTHERDRUGS',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.otherdrugs,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_cn_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_CN_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_cn_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_cn_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_CN_2',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_cn_2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_cn_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_CN_3',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_cn_3,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.study_arm is not null then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_ARM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.study_arm,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.study_center is not null then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_CENTER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.study_center,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.study_protocol_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_PROTOCOL_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.study_protocol_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.safety_received_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'SAFETY_RECEIVED_DATE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.safety_received_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.causality_assessment is not null then
                halo.get_audit_values(
                    p_source_name      => 'CAUSALITY_ASSESSMENT',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.causality_assessment,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.study_type_other_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'STUDY_TYPE_OTHER_ID',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.study_type_other_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_11_2_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_11_2_LOCAL',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_11_2_local,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_5_2_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_5_2_LOCAL',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_5_2_local,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fda_c_1_12 is not null then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_1_12',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fda_c_1_12,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fda_c_1_7_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_1_7_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fda_c_1_7_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fda_c_5_5a is not null then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_5_5A',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fda_c_5_5a,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fda_c_5_5b is not null then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_5_5B',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fda_c_5_5b,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fda_c_5_6_r is not null then
                halo.get_audit_values(
                    p_source_name      => 'FDA_C_5_6_R',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fda_c_5_6_r,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.icsr_unblinded_by_user is not null then
                halo.get_audit_values(
                    p_source_name      => 'ICSR_UNBLINDED_BY_USER',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.icsr_unblinded_by_user,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.unblinding_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDING_DATE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unblinding_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.unblinding_reason is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDING_REASON',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unblinding_reason,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.unblinding_comment is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNBLINDING_COMMENT',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unblinding_comment,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_nca_eudamed_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_EUDAMED_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_nca_eudamed_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_nca_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_NAME',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_nca_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_nca_address is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_ADDRESS',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_nca_address,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_nca_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NCA_REF_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_nca_ref_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_eudamed_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_EUDAMED_REF_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_eudamed_ref_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_fcsa_mfr_internal_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FCSA_MFR_INTERNAL_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_fcsa_mfr_internal_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_fsca_incident_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FSCA_INCIDENT_REF_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_fsca_incident_ref_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_fsca_nca_coordinating is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FSCA_NCA_COORDINATING',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_fsca_nca_coordinating,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_trend_other_nca_recpt is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_TREND_OTHER_NCA_RECPT',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_trend_other_nca_recpt,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_report_next_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_REPORT_NEXT_DATE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_report_next_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_report_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FSCA_NCA_COORDINATING',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_fsca_nca_coordinating,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_e2br3_c_audit enable;

