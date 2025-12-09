-- liquibase formatted sql
-- changeset HALODB:1764329784772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_4_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_4_r_audit.sql:null:4e25b9efc401dd468bf9bb598a09a110570588cd:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_4_r_audit after
    insert or update or delete on halodb.gom_e2br3_g_k_4_r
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
            if nvl(:old.g_k_4_r_6a,
                   '-1') <> nvl(:new.g_k_4_r_6a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_6A',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_6a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_6a,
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

            if nvl(:old.g_k_4_r_6b,
                   '-1') <> nvl(:new.g_k_4_r_6b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_6B',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_6b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_6b,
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

            if nvl(:old.g_k_4_r_1a,
                   '-1') <> nvl(:new.g_k_4_r_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_1A',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_1a,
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

            if nvl(:old.g_k_4_r_1b,
                   '-1') <> nvl(:new.g_k_4_r_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_1B',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_1b,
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
                    p_page_id          => 650,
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

            if nvl(:old.g_k_4_r_2,
                   '-1') <> nvl(:new.g_k_4_r_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_2',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_2,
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

            if nvl(:old.g_k_4_r_3,
                   '-1') <> nvl(:new.g_k_4_r_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_3',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_3,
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

            if nvl(:old.g_k_4_r_10_1,
                   '-1') <> nvl(:new.g_k_4_r_10_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_1',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_10_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_10_1,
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

            if nvl(:old.g_k_4_r_4,
                   '-1') <> nvl(:new.g_k_4_r_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_4',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_4,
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

            if nvl(:old.g_k_4_r_5,
                   '-1') <> nvl(:new.g_k_4_r_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_5',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_5,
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

            if nvl(:old.g_k_4_r_9_1,
                   '-1') <> nvl(:new.g_k_4_r_9_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_1',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_9_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_9_1,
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

            if nvl(:old.g_k_4_r_8,
                   '-1') <> nvl(:new.g_k_4_r_8,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_8',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_8,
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

            if nvl(:old.g_k_4_r_7,
                   '-1') <> nvl(:new.g_k_4_r_7,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_7',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_7,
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

            if nvl(:old.g_k_4_r_11_1,
                   '-1') <> nvl(:new.g_k_4_r_11_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_1',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_11_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_11_1,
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

            if nvl(:old.g_k_4_r_10_1_codelist,
                   '-1') <> nvl(:new.g_k_4_r_10_1_codelist,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_1_CODELIST',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_10_1_codelist,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_10_1_codelist,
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

            if nvl(:old.g_k_4_r_11_1_codelist,
                   '-1') <> nvl(:new.g_k_4_r_11_1_codelist,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_1_CODELIST',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_11_1_codelist,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_11_1_codelist,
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

            if nvl(:old.frequency_b_4_k_5_3,
                   '-1') <> nvl(:new.frequency_b_4_k_5_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FREQUENCY_B_4_K_5_3',
                    p_page_id          => 650,
                    p_value            => :new.frequency_b_4_k_5_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.frequency_b_4_k_5_3,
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
                    p_page_id          => 650,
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

            if nvl(:old.g_k_4_r_9_2a,
                   '-1') <> nvl(:new.g_k_4_r_9_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_2A',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_9_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_9_2a,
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

            if nvl(:old.g_k_4_r_9_2b,
                   '-1') <> nvl(:new.g_k_4_r_9_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_2B',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_9_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_9_2b,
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

            if nvl(:old.g_k_4_r_10_2a,
                   '-1') <> nvl(:new.g_k_4_r_10_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_2A',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_10_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_10_2a,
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

            if nvl(:old.g_k_4_r_10_2b,
                   '-1') <> nvl(:new.g_k_4_r_10_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_2B',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_10_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_10_2b,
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

            if nvl(:old.g_k_4_r_11_2a,
                   '-1') <> nvl(:new.g_k_4_r_11_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_2A',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_11_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_11_2a,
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

            if nvl(:old.g_k_4_r_11_2b,
                   '-1') <> nvl(:new.g_k_4_r_11_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_2B',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_11_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_11_2b,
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

            if nvl(:old.g_k_4_r_cn_1,
                   '-1') <> nvl(:new.g_k_4_r_cn_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_CN_1',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_cn_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_cn_1,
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

            if nvl(:old.g_k_4_r_9_1_codelist,
                   '-1') <> nvl(:new.g_k_4_r_9_1_codelist,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_1_CODELIST',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_9_1_codelist,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_9_1_codelist,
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

            if nvl(:old.g_k_4_r_9_1_local,
                   '-1') <> nvl(:new.g_k_4_r_9_1_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_1_LOCAL',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_9_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_9_1_local,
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
--            if nvl(:OLD.G_K_4_R_CN_1, '-1') <> nvl(:NEW.G_K_4_R_CN_1, '-1') then HALO.GET_AUDIT_VALUES(p_source_name => 'G_K_4_R_CN_1', p_page_id => 650, p_value => :NEW.G_K_4_R_CN_1, p_decode_value => decode_value, p_label => decode_label, p_value_old => :OLD.G_K_4_R_CN_1, p_interactive_grid => 0, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , decode_value, :NEW.master_id, record_version, decode_value_old); end if;
            if nvl(:old.expiration_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.expiration_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EXPIRATION_DATE',
                    p_page_id          => 650,
                    p_value            => :new.expiration_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.expiration_date,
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

            if nvl(:old.g_k_4_r_10_1_local,
                   '-1') <> nvl(:new.g_k_4_r_10_1_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_1_LOCAL',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_10_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_10_1_local,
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

            if nvl(:old.g_k_4_r_8_local,
                   '-1') <> nvl(:new.g_k_4_r_8_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_8_LOCAL',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_8_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_8_local,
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

            if nvl(:old.g_k_4_r_7_local,
                   '-1') <> nvl(:new.g_k_4_r_7_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_7_LOCAL',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_7_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_7_local,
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

            if nvl(:old.g_k_4_r_11_1_local,
                   '-1') <> nvl(:new.g_k_4_r_11_1_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_1_LOCAL',
                    p_page_id          => 650,
                    p_value            => :new.g_k_4_r_11_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_4_r_11_1_local,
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

            if nvl(:old.daily_dosage,
                   '-1') <> nvl(:new.daily_dosage,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DAILY_DOSAGE',
                    p_page_id          => 650,
                    p_value            => :new.daily_dosage,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.daily_dosage,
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

            if nvl(:old.auto_calc_yes_no,
                   '-1') <> nvl(:new.auto_calc_yes_no,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTO_CALC_YES_NO',
                    p_page_id          => 650,
                    p_value            => :new.auto_calc_yes_no,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auto_calc_yes_no,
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
            if :old.g_k_4_r_6a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_6A',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_6a,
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

            if :old.g_k_4_r_6b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_6B',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_6b,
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

            if :old.g_k_4_r_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_1A',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_1a,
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

            if :old.g_k_4_r_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_1B',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_1b,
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
                    p_page_id          => 650,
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

            if :old.g_k_4_r_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_2',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_2,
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

            if :old.g_k_4_r_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_3',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_3,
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

            if :old.g_k_4_r_10_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_1',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_10_1,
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

            if :old.g_k_4_r_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_4',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_4,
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

            if :old.g_k_4_r_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_5',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_5,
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

            if :old.g_k_4_r_9_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_1',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_9_1,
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

            if :old.g_k_4_r_8 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_8',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_8,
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

            if :old.g_k_4_r_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_7',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_7,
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

            if :old.g_k_4_r_11_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_1',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_11_1,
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

            if :old.g_k_4_r_10_1_codelist is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_1_CODELIST',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_10_1_codelist,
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

            if :old.g_k_4_r_11_1_codelist is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_1_CODELIST',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_11_1_codelist,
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

            if :old.frequency_b_4_k_5_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'FREQUENCY_B_4_K_5_3',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.frequency_b_4_k_5_3,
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
                    p_page_id          => 650,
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

            if :old.g_k_4_r_9_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_2A',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_9_2a,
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

            if :old.g_k_4_r_9_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_2B',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_9_2b,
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

            if :old.g_k_4_r_10_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_2A',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_10_2a,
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

            if :old.g_k_4_r_10_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_2B',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_10_2b,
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

            if :old.g_k_4_r_11_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_2A',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_11_2a,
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

            if :old.g_k_4_r_11_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_2B',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_11_2b,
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

            if :old.g_k_4_r_cn_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_CN_1',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_cn_1,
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

            if :old.g_k_4_r_9_1_codelist is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_1_CODELIST',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_9_1_codelist,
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

            if :old.g_k_4_r_9_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_9_1_LOCAL',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_9_1_local,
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
--            if :OLD.G_K_4_R_CN_1 is not null then HALO.GET_AUDIT_VALUES(p_source_name => 'G_K_4_R_CN_1', p_page_id => 650, p_value => null, p_decode_value => decode_value, p_label => decode_label, p_interactive_grid => 0, p_value_old => :OLD.G_K_4_R_CN_1, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , '[Deleted]', :OLD.master_id, record_version, decode_value_old); end if;
            if :old.expiration_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXPIRATION_DATE',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.expiration_date,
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

            if :old.g_k_4_r_10_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_10_1_LOCAL',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_10_1_local,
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

            if :old.g_k_4_r_8_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_8_LOCAL',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_8_local,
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

            if :old.g_k_4_r_7_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_7_LOCAL',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_7_local,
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

            if :old.g_k_4_r_11_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_4_R_11_1_LOCAL',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_4_r_11_1_local,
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

            if :old.daily_dosage is not null then
                halo.get_audit_values(
                    p_source_name      => 'DAILY_DOSAGE',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.daily_dosage,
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

            if :old.auto_calc_yes_no is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTO_CALC_YES_NO',
                    p_page_id          => 650,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auto_calc_yes_no,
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

alter trigger halodb.trg_gom_e2br3_g_k_4_r_audit enable;

