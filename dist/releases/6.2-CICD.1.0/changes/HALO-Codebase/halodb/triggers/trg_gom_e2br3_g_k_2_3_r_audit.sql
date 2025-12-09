-- liquibase formatted sql
-- changeset HALODB:1764329782700 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_2_3_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_2_3_r_audit.sql:null:88ecf8596ddd6eb8e746535019e0fa727b04ad32:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_2_3_r_audit after
    insert or update or delete on halodb.gom_e2br3_g_k_2_3_r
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
            if nvl(:old.g_k_2_3_r_1,
                   '-1') <> nvl(:new.g_k_2_3_r_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_1,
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

            if nvl(:old.g_k_2_3_r_1_local,
                   '-1') <> nvl(:new.g_k_2_3_r_1_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1_LOCAL',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_1_local,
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

            if nvl(:old.g_k_2_3_r_3a,
                   '-1') <> nvl(:new.g_k_2_3_r_3a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_3A',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_3a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_3a,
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

            if nvl(:old.g_k_2_3_r_3b,
                   '-1') <> nvl(:new.g_k_2_3_r_3b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_3B',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_3b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_3b,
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

            if nvl(:old.product_id,
                   '-1') <> nvl(:new.product_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_ID',
                    p_page_id          => 680,
                    p_value            => :new.product_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_id,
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

            if nvl(:old.g_k_2_3_r_2a,
                   '-1') <> nvl(:new.g_k_2_3_r_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_2A',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_2a,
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

            if nvl(:old.g_k_2_3_r_2b,
                   '-1') <> nvl(:new.g_k_2_3_r_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_2B',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_2b,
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

            if nvl(:old.g_k_2_3_r_1_kr_1a,
                   '-1') <> nvl(:new.g_k_2_3_r_1_kr_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1_KR_1A',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_1_kr_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_1_kr_1a,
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

            if nvl(:old.g_k_2_3_r_1_kr_1b,
                   '-1') <> nvl(:new.g_k_2_3_r_1_kr_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1_KR_1B',
                    p_page_id          => 680,
                    p_value            => :new.g_k_2_3_r_1_kr_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_3_r_1_kr_1b,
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

            if nvl(:old.whodrug_id,
                   '-1') <> nvl(:new.whodrug_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_ID',
                    p_page_id          => 680,
                    p_value            => :new.whodrug_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.whodrug_id,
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

            if nvl(:old.whodrug_version,
                   '-1') <> nvl(:new.whodrug_version,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_VERSION',
                    p_page_id          => 680,
                    p_value            => :new.whodrug_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.whodrug_version,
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

            if nvl(:old.substance_name_override,
                   '-1') <> nvl(:new.substance_name_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUBSTANCE_NAME_OVERRIDE',
                    p_page_id          => 680,
                    p_value            => :new.substance_name_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.substance_name_override,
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

            if nvl(:old.subid_target_override,
                   '-1') <> nvl(:new.subid_target_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUBID_TARGET_OVERRIDE',
                    p_page_id          => 680,
                    p_value            => :new.subid_target_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.subid_target_override,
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

            if nvl(:old.map_icsr_substance_term_id,
                   '-1') <> nvl(:new.map_icsr_substance_term_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                    p_page_id          => 680,
                    p_value            => :new.map_icsr_substance_term_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.map_icsr_substance_term_id,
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
                   '-1') <> nvl(:new.seq_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 680,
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

            if nvl(:old.migration_substance_term,
                   '-1') <> nvl(:new.migration_substance_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_SUBSTANCE_TERM',
                    p_page_id          => 680,
                    p_value            => :new.migration_substance_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_substance_term,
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

            if nvl(:old.migration_substance_type,
                   '-1') <> nvl(:new.migration_substance_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_SUBSTANCE_TYPE',
                    p_page_id          => 680,
                    p_value            => :new.migration_substance_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_substance_type,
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

            if nvl(:old.migration_substance_code,
                   '-1') <> nvl(:new.migration_substance_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_SUBSTANCE_CODE',
                    p_page_id          => 680,
                    p_value            => :new.migration_substance_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_substance_code,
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
            if :old.g_k_2_3_r_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_1,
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

            if :old.g_k_2_3_r_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1_LOCAL',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_1_local,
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

            if :old.g_k_2_3_r_3a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_3A',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_3a,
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

            if :old.g_k_2_3_r_3b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_3B',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_3b,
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

            if :old.product_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_ID',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_id,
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

            if :old.g_k_2_3_r_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_2A',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_2a,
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

            if :old.g_k_2_3_r_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_2B',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_2b,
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

            if :old.g_k_2_3_r_1_kr_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1_KR_1A',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_1_kr_1a,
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

            if :old.g_k_2_3_r_1_kr_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_3_R_1_KR_1B',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_3_r_1_kr_1b,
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

            if :old.whodrug_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_ID',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.whodrug_id,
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

            if :old.whodrug_version is not null then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_VERSION',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.whodrug_version,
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

            if :old.substance_name_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUBSTANCE_NAME_OVERRIDE',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.substance_name_override,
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

            if :old.subid_target_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUBID_TARGET_OVERRIDE',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.subid_target_override,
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

            if :old.map_icsr_substance_term_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.map_icsr_substance_term_id,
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
                    p_page_id          => 680,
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

            if :old.migration_substance_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_SUBSTANCE_TERM',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_substance_term,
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

            if :old.migration_substance_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_SUBSTANCE_TYPE',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_substance_type,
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

            if :old.migration_substance_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_SUBSTANCE_CODE',
                    p_page_id          => 680,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_substance_code,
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

alter trigger halodb.trg_gom_e2br3_g_k_2_3_r_audit enable;

