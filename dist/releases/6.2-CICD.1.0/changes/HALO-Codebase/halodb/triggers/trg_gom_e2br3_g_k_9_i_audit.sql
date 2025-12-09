-- liquibase formatted sql
-- changeset HALODB:1764329787410 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_9_i_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_9_i_audit.sql:null:50f68b3d6c2be4c5b23f53e599696e9c6391b9d5:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_9_i_audit after
    insert or update or delete on halodb.gom_e2br3_g_k_9_i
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
            if nvl(:old.g_k_9_i_1,
                   '-1') <> nvl(:new.g_k_9_i_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_1',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_1,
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

            if nvl(:old.g_k_9_i_3_1a,
                   '-1') <> nvl(:new.g_k_9_i_3_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1A',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_3_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_1a,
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

            if nvl(:old.g_k_9_i_3_1b,
                   '-1') <> nvl(:new.g_k_9_i_3_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1B',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_3_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_1b,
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

            if nvl(:old.g_k_9_i_3_2a,
                   '-1') <> nvl(:new.g_k_9_i_3_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2A',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_3_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_2a,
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

            if nvl(:old.g_k_9_i_3_2b,
                   '-1') <> nvl(:new.g_k_9_i_3_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2B',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_3_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_2b,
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

            if nvl(:old.g_k_9_i_4,
                   '-1') <> nvl(:new.g_k_9_i_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_4',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_4,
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
                    p_page_id          => 641,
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

            if nvl(:old.g_k_9_i_2_r_listedness,
                   '-1') <> nvl(:new.g_k_9_i_2_r_listedness,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_LISTEDNESS',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_listedness,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_listedness,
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

            if nvl(:old.g_k_9_i_2_r_3,
                   '-1') <> nvl(:new.g_k_9_i_2_r_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_3',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_3,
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

            if nvl(:old.g_k_9_i_2_r_1,
                   '-1') <> nvl(:new.g_k_9_i_2_r_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_1',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_1,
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

            if nvl(:old.g_k_9_i_2_r_2,
                   '-1') <> nvl(:new.g_k_9_i_2_r_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_2',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_2,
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

            if nvl(:old.g_k_9_i_2_r_2_local,
                   '-1') <> nvl(:new.g_k_9_i_2_r_2_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_2_LOCAL',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_2_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_2_local,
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

            if nvl(:old.event_id,
                   '-1') <> nvl(:new.event_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 641,
                    p_value            => :new.event_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_id,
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

            if nvl(:old.ae_dechallenge,
                   '-1') <> nvl(:new.ae_dechallenge,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AE_DECHALLENGE',
                    p_page_id          => 641,
                    p_value            => :new.ae_dechallenge,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ae_dechallenge,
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

            if nvl(:old.ae_rechallenge,
                   '-1') <> nvl(:new.ae_rechallenge,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AE_RECHALLENGE',
                    p_page_id          => 641,
                    p_value            => :new.ae_rechallenge,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ae_rechallenge,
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

            if nvl(:old.aer_dechallenge,
                   '-1') <> nvl(:new.aer_dechallenge,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AER_DECHALLENGE',
                    p_page_id          => 641,
                    p_value            => :new.aer_dechallenge,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.aer_dechallenge,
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

            if nvl(:old.aer_rechallenge,
                   '-1') <> nvl(:new.aer_rechallenge,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AER_RECHALLENGE',
                    p_page_id          => 641,
                    p_value            => :new.aer_rechallenge,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.aer_rechallenge,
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

            if nvl(:old.g_k_9_i_2_r_2_kr_1,
                   '-1') <> nvl(:new.g_k_9_i_2_r_2_kr_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_2_KR_1',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_2_kr_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_2_kr_1,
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

            if nvl(:old.g_k_9_i_2_r_3_kr_1,
                   '-1') <> nvl(:new.g_k_9_i_2_r_3_kr_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_3_KR_1',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_3_kr_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_3_kr_1,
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

            if nvl(:old.g_k_9_i_2_r_3_kr_2,
                   '-1') <> nvl(:new.g_k_9_i_2_r_3_kr_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_3_KR_2',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_3_kr_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_3_kr_2,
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
                    p_page_id          => 641,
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

            if nvl(:old.g_k_9_i_2_r_cn_1,
                   '-1') <> nvl(:new.g_k_9_i_2_r_cn_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_CN_1',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_cn_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_cn_1,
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

            if nvl(:old.g_k_9_i_2_r_cn_2,
                   '-1') <> nvl(:new.g_k_9_i_2_r_cn_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_CN_2',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_2_r_cn_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_2_r_cn_2,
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

            if nvl(:old.g_k_9_i_cn_1,
                   '-1') <> nvl(:new.g_k_9_i_cn_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_CN_1',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_cn_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_cn_1,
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

            if nvl(:old.g_k_9_i_cn_2,
                   '-1') <> nvl(:new.g_k_9_i_cn_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_CN_2',
                    p_page_id          => 641,
                    p_value            => :new.g_k_9_i_cn_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_cn_2,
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
                    p_page_id          => 641,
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
            if :old.g_k_9_i_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_1',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_1,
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

            if :old.g_k_9_i_3_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1A',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_1a,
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

            if :old.g_k_9_i_3_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1B',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_1b,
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

            if :old.g_k_9_i_3_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2A',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_2a,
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

            if :old.g_k_9_i_3_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2B',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_2b,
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

            if :old.g_k_9_i_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_4',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_4,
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
                    p_page_id          => 641,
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

            if :old.g_k_9_i_2_r_listedness is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_LISTEDNESS',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_listedness,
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

            if :old.g_k_9_i_2_r_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_3',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_3,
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

            if :old.g_k_9_i_2_r_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_1',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_1,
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

            if :old.g_k_9_i_2_r_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_2',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_2,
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

            if :old.g_k_9_i_2_r_2_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_2_LOCAL',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_2_local,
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

            if :old.event_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_id,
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

            if :old.ae_dechallenge is not null then
                halo.get_audit_values(
                    p_source_name      => 'AE_DECHALLENGE',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ae_dechallenge,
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

            if :old.ae_rechallenge is not null then
                halo.get_audit_values(
                    p_source_name      => 'AE_RECHALLENGE',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ae_rechallenge,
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

            if :old.aer_dechallenge is not null then
                halo.get_audit_values(
                    p_source_name      => 'AER_DECHALLENGE',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.aer_dechallenge,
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

            if :old.aer_rechallenge is not null then
                halo.get_audit_values(
                    p_source_name      => 'AER_RECHALLENGE',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.aer_rechallenge,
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

            if :old.g_k_9_i_2_r_2_kr_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_2_KR_1',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_2_kr_1,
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

            if :old.g_k_9_i_2_r_3_kr_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_3_KR_1',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_3_kr_1,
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

            if :old.g_k_9_i_2_r_3_kr_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_3_KR_2',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_3_kr_2,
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
                    p_page_id          => 641,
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

            if :old.g_k_9_i_2_r_cn_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_CN_1',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_cn_1,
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

            if :old.g_k_9_i_2_r_cn_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_2_R_CN_2',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_2_r_cn_2,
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

            if :old.g_k_9_i_cn_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_CN_1',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_cn_1,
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

            if :old.g_k_9_i_cn_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_CN_2',
                    p_page_id          => 641,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_cn_2,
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
                    p_page_id          => 641,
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

alter trigger halodb.trg_gom_e2br3_g_k_9_i_audit enable;

