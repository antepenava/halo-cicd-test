-- liquibase formatted sql
-- changeset HALODB:1764329750347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_audit.sql:null:b9b5d7654d9a0b53684e50e779cd6ff1ce4f95cc:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_audit after
    insert or update or delete on halodb.gom_e2bfda_b_4_k_20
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
            if nvl(:old.b_4_k_20_fda_1,
                   '-1') <> nvl(:new.b_4_k_20_fda_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_1',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_1,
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

            if nvl(:old.b_4_k_20_fda_2,
                   '-1') <> nvl(:new.b_4_k_20_fda_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_2',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_2,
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

            if nvl(:old.b_4_k_20_fda_3,
                   '-1') <> nvl(:new.b_4_k_20_fda_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_3',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_3,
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

            if nvl(:old.b_4_k_2_4_fda_1b,
                   '-1') <> nvl(:new.b_4_k_2_4_fda_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_4_FDA_1B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_2_4_fda_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_2_4_fda_1b,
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

            if nvl(:old.b_4_k_2_4_fda_1a,
                   '-1') <> nvl(:new.b_4_k_2_4_fda_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_4_FDA_1A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_2_4_fda_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_2_4_fda_1a,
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

            if nvl(:old.b_4_k_2_fda_5,
                   '-1') <> nvl(:new.b_4_k_2_fda_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_FDA_5',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_2_fda_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_2_fda_5,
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

            if nvl(:old.b_4_k_2_6_fda_1b,
                   '-1') <> nvl(:new.b_4_k_2_6_fda_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_6_FDA_1B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_2_6_fda_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_2_6_fda_1b,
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

            if nvl(:old.b_4_k_2_6_fda_1a,
                   '-1') <> nvl(:new.b_4_k_2_6_fda_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_6_FDA_1A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_2_6_fda_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_2_6_fda_1a,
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

            if nvl(:old.b_4_k_20_fda_4a,
                   '-1') <> nvl(:new.b_4_k_20_fda_4a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_4a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4a,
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

            if nvl(:old.b_4_k_20_fda_4b,
                   '-1') <> nvl(:new.b_4_k_20_fda_4b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_4b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4b,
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

            if nvl(:old.b_4_k_20_fda_4c,
                   '-1') <> nvl(:new.b_4_k_20_fda_4c,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4C',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_4c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4c,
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

            if nvl(:old.b_4_k_20_fda_4d,
                   '-1') <> nvl(:new.b_4_k_20_fda_4d,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4D',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_4d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4d,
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

            if nvl(:old.b_4_k_20_fda_4e,
                   '-1') <> nvl(:new.b_4_k_20_fda_4e,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4E',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_4e,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4e,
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

            if nvl(:old.b_4_k_20_fda_5,
                   '-1') <> nvl(:new.b_4_k_20_fda_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_5',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_5,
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

            if nvl(:old.b_4_k_20_fda_6,
                   '-1') <> nvl(:new.b_4_k_20_fda_6,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_6',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_6,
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

            if nvl(:old.b_4_k_20_fda_7,
                   '-1') <> nvl(:new.b_4_k_20_fda_7,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_7',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_7,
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

            if nvl(:old.b_4_k_20_fda_8,
                   '-1') <> nvl(:new.b_4_k_20_fda_8,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_8',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_8,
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

            if nvl(:old.b_4_k_20_fda_9b,
                   '-1') <> nvl(:new.b_4_k_20_fda_9b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_9B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_9b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_9b,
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

            if nvl(:old.b_4_k_20_fda_9a,
                   '-1') <> nvl(:new.b_4_k_20_fda_9a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_9A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_9a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_9a,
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

            if nvl(:old.b_4_k_20_fda_10b,
                   '-1') <> nvl(:new.b_4_k_20_fda_10b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_10B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_10b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_10b,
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

            if nvl(:old.b_4_k_20_fda_10a,
                   '-1') <> nvl(:new.b_4_k_20_fda_10a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_10A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_10a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_10a,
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

            if nvl(:old.b_4_k_20_fda_11a,
                   '-1') <> nvl(:new.b_4_k_20_fda_11a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_11A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_11a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_11a,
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

            if nvl(:old.b_4_k_20_fda_11b,
                   '-1') <> nvl(:new.b_4_k_20_fda_11b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_11B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_11b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_11b,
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

            if nvl(:old.b_4_k_20_fda_12,
                   '-1') <> nvl(:new.b_4_k_20_fda_12,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_12',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_12,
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

            if nvl(:old.b_4_k_20_fda_13a,
                   '-1') <> nvl(:new.b_4_k_20_fda_13a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_13A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_13a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_13a,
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

            if nvl(:old.b_4_k_20_fda_13b,
                   '-1') <> nvl(:new.b_4_k_20_fda_13b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_13B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_13b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_13b,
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

            if nvl(:old.b_4_k_20_fda_14_1a,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1a,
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

            if nvl(:old.b_4_k_20_fda_14_1b,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1b,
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

            if nvl(:old.b_4_k_20_fda_14_1c,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1c,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1C',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1c,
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

            if nvl(:old.b_4_k_20_fda_14_1d,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1d,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1D',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1d,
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

            if nvl(:old.b_4_k_20_fda_14_1e,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1e,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1E',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1e,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1e,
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

            if nvl(:old.b_4_k_20_fda_14_1f,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1f,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1F',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1f,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1f,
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

            if nvl(:old.b_4_k_20_fda_14_1g,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1g,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1G',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1g,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1g,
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

            if nvl(:old.b_4_k_20_fda_14_1h,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1h,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1H',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1h,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1h,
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

            if nvl(:old.b_4_k_20_fda_14_1i,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1i,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1I',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1i,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1i,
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

            if nvl(:old.b_4_k_20_fda_14_1i_local,
                   '-1') <> nvl(:new.b_4_k_20_fda_14_1i_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1I_LOCAL',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_14_1i_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1i_local,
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

            if nvl(:old.b_4_k_20_fda_15,
                   '-1') <> nvl(:new.b_4_k_20_fda_15,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_15',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_15,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_15,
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

            if nvl(:old.b_4_k_20_fda_17,
                   '-1') <> nvl(:new.b_4_k_20_fda_17,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_17',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_17,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_17,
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

            if nvl(:old.b_4_k_20_fda_18_1a,
                   '-1') <> nvl(:new.b_4_k_20_fda_18_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_18_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1a,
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

            if nvl(:old.b_4_k_20_fda_18_1b,
                   '-1') <> nvl(:new.b_4_k_20_fda_18_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_18_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1b,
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

            if nvl(:old.b_4_k_20_fda_18_1c,
                   '-1') <> nvl(:new.b_4_k_20_fda_18_1c,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1C',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_18_1c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1c,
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

            if nvl(:old.b_4_k_20_fda_18_1d,
                   '-1') <> nvl(:new.b_4_k_20_fda_18_1d,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1D',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_18_1d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1d,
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

            if nvl(:old.b_4_k_20_fda_20,
                   '-1') <> nvl(:new.b_4_k_20_fda_20,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_20',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_20,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.b_4_k_20_fda_20,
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
            if :old.b_4_k_20_fda_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_1',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_1,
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

            if :old.b_4_k_20_fda_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_2',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_2,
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

            if :old.b_4_k_20_fda_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_3',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_3,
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

            if :old.b_4_k_2_4_fda_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_4_FDA_1B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_2_4_fda_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_2_4_fda_1b,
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

            if :old.b_4_k_2_4_fda_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_4_FDA_1A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_2_4_fda_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_2_4_fda_1a,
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

            if :old.b_4_k_2_fda_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_FDA_5',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_2_fda_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_2_fda_5,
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

            if :old.b_4_k_2_6_fda_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_6_FDA_1B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_2_6_fda_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_2_6_fda_1b,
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

            if :old.b_4_k_2_6_fda_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_2_6_FDA_1A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_2_6_fda_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_2_6_fda_1a,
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

            if :old.b_4_k_20_fda_4a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_4a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4a,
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

            if :old.b_4_k_20_fda_4b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_4b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4b,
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

            if :old.b_4_k_20_fda_4c is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4C',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_4c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4c,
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

            if :old.b_4_k_20_fda_4d is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4D',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_4d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4d,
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

            if :old.b_4_k_20_fda_4e is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_4E',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_4e,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_4e,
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

            if :old.b_4_k_20_fda_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_5',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_5,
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

            if :old.b_4_k_20_fda_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_6',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_6,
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

            if :old.b_4_k_20_fda_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_7',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_7,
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

            if :old.b_4_k_20_fda_8 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_8',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_8,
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

            if :old.b_4_k_20_fda_9b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_9B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_9b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_9b,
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

            if :old.b_4_k_20_fda_9a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_9A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_9a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_9a,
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

            if :old.b_4_k_20_fda_10b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_10B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_10b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_10b,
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

            if :old.b_4_k_20_fda_10a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_10A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_10a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_10a,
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

            if :old.b_4_k_20_fda_11a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_11A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_11a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_11a,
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

            if :old.b_4_k_20_fda_11b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_11B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_11b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_11b,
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

            if :old.b_4_k_20_fda_12 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_12',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_12,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_12,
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

            if :old.b_4_k_20_fda_13a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_13A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_13a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_13a,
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

            if :old.b_4_k_20_fda_13b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_13B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_13b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_13b,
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

            if :old.b_4_k_20_fda_14_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1a,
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

            if :old.b_4_k_20_fda_14_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1b,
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

            if :old.b_4_k_20_fda_14_1c is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1C',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1c,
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

            if :old.b_4_k_20_fda_14_1d is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1D',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1d,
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

            if :old.b_4_k_20_fda_14_1e is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1E',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1e,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1e,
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

            if :old.b_4_k_20_fda_14_1f is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1F',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1f,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1f,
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

            if :old.b_4_k_20_fda_14_1g is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1G',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1g,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1g,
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

            if :old.b_4_k_20_fda_14_1h is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1H',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1h,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1h,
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

            if :old.b_4_k_20_fda_14_1i is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1I',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1i,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1i,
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

            if :old.b_4_k_20_fda_14_1i_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_14_1I_LOCAL',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_14_1i_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_14_1i_local,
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

            if :old.b_4_k_20_fda_15 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_15',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_15,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_15,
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

            if :old.b_4_k_20_fda_17 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_17',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_17,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_17,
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

            if :old.b_4_k_20_fda_18_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_18_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1a,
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

            if :old.b_4_k_20_fda_18_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_18_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1b,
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

            if :old.b_4_k_20_fda_18_1c is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1C',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_18_1c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1c,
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

            if :old.b_4_k_20_fda_18_1d is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_18_1D',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_18_1d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_18_1d,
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

            if :old.b_4_k_20_fda_20 is not null then
                halo.get_audit_values(
                    p_source_name      => 'B_4_K_20_FDA_20',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_20,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_20,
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

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_audit enable;

