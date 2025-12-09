-- liquibase formatted sql
-- changeset HALODB:1764329769976 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_8_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_8_r_audit.sql:null:768e0693fa994163fabadb4f6562075fd8941ad4:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_8_r_audit after
    insert or update or delete on halodb.gom_e2br3_d_8_r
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
            if nvl(:old.d_8_r_1,
                   '-1') <> nvl(:new.d_8_r_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1,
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

            if nvl(:old.d_8_r_1_local,
                   '-1') <> nvl(:new.d_8_r_1_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_LOCAL',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_local,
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

            if nvl(:old.d_8_r_2a,
                   '-1') <> nvl(:new.d_8_r_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_2A',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_2a,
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

            if nvl(:old.d_8_r_2b,
                   '-1') <> nvl(:new.d_8_r_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_2B',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_2b,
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

            if nvl(:old.d_8_r_3a,
                   '-1') <> nvl(:new.d_8_r_3a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_3A',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_3a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_3a,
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

            if nvl(:old.d_8_r_3b,
                   '-1') <> nvl(:new.d_8_r_3b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_3B',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_3b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_3b,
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

            if nvl(:old.d_8_r_4,
                   '-1') <> nvl(:new.d_8_r_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_4',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_4,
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

            if nvl(:old.d_8_r_5,
                   '-1') <> nvl(:new.d_8_r_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_5',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_5,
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

            if nvl(:old.d_8_r_6a,
                   '-1') <> nvl(:new.d_8_r_6a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6A',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_6a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_6a,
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

            if nvl(:old.d_8_r_6b,
                   '-1') <> nvl(:new.d_8_r_6b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_6b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_6b,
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

            if nvl(:old.d_8_r_7a,
                   '-1') <> nvl(:new.d_8_r_7a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7A',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_7a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_7a,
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

            if nvl(:old.d_8_r_7b,
                   '-1') <> nvl(:new.d_8_r_7b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_7b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_7b,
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

            if nvl(:old.d_8_r_1_kr_1a,
                   '-1') <> nvl(:new.d_8_r_1_kr_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_KR_1A',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_1_kr_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_kr_1a,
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

            if nvl(:old.d_8_r_1_kr_1b,
                   '-1') <> nvl(:new.d_8_r_1_kr_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_KR_1B',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_1_kr_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_kr_1b,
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
                    p_page_id          => 669,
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
                    p_page_id          => 669,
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

            if nvl(:old.seq_num,
                   '-1') <> nvl(:new.seq_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 669,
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

            if nvl(:old.d_8_r_6b_pt_code,
                   '-1') <> nvl(:new.d_8_r_6b_pt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_PT_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_6b_pt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_6b_pt_code,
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

            if nvl(:old.d_8_r_7b_pt_code,
                   '-1') <> nvl(:new.d_8_r_7b_pt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_PT_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_7b_pt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_7b_pt_code,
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

            if nvl(:old.d_8_r_6b_hlt_code,
                   '-1') <> nvl(:new.d_8_r_6b_hlt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_HLT_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_6b_hlt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_6b_hlt_code,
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

            if nvl(:old.d_8_r_7b_hlt_code,
                   '-1') <> nvl(:new.d_8_r_7b_hlt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_HLT_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_7b_hlt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_7b_hlt_code,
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

            if nvl(:old.d_8_r_6b_hlgt_code,
                   '-1') <> nvl(:new.d_8_r_6b_hlgt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_HLGT_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_6b_hlgt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_6b_hlgt_code,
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

            if nvl(:old.d_8_r_7b_hlgt_code,
                   '-1') <> nvl(:new.d_8_r_7b_hlgt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_HLGT_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_7b_hlgt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_7b_hlgt_code,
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

            if nvl(:old.d_8_r_6b_soc_code,
                   '-1') <> nvl(:new.d_8_r_6b_soc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_SOC_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_6b_soc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_6b_soc_code,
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

            if nvl(:old.d_8_r_7b_soc_code,
                   '-1') <> nvl(:new.d_8_r_7b_soc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_SOC_CODE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_7b_soc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_7b_soc_code,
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

            if nvl(:old.map_reported_term_id,
                   '-1') <> nvl(:new.map_reported_term_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MAP_REPORTED_TERM_ID',
                    p_page_id          => 669,
                    p_value            => :new.map_reported_term_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.map_reported_term_id,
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

            if nvl(:old.blinded_derived_flag,
                   '-1') <> nvl(:new.blinded_derived_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BLINDED_DERIVED_FLAG',
                    p_page_id          => 669,
                    p_value            => :new.blinded_derived_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.blinded_derived_flag,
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

            if nvl(:old.drug_name_override,
                   '-1') <> nvl(:new.drug_name_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DRUG_NAME_OVERRIDE',
                    p_page_id          => 669,
                    p_value            => :new.drug_name_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.drug_name_override,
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

            if nvl(:old.mpid_target_override,
                   '-1') <> nvl(:new.mpid_target_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPID_TARGET_OVERRIDE',
                    p_page_id          => 669,
                    p_value            => :new.mpid_target_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpid_target_override,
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

            if nvl(:old.phpid_target_override,
                   '-1') <> nvl(:new.phpid_target_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PHPID_TARGET_OVERRIDE',
                    p_page_id          => 669,
                    p_value            => :new.phpid_target_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.phpid_target_override,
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

            if nvl(:old.migration_drug_type,
                   '-1') <> nvl(:new.migration_drug_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TYPE',
                    p_page_id          => 669,
                    p_value            => :new.migration_drug_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_drug_type,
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

            if nvl(:old.black_triangle_flag,
                   '-1') <> nvl(:new.black_triangle_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BLACK_TRIANGLE_FLAG',
                    p_page_id          => 669,
                    p_value            => :new.black_triangle_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.black_triangle_flag,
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

            if nvl(:old.atc_code,
                   '-1') <> nvl(:new.atc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATC_CODE',
                    p_page_id          => 669,
                    p_value            => :new.atc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.atc_code,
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

            if nvl(:old.formulation_freetext,
                   '-1') <> nvl(:new.formulation_freetext,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT',
                    p_page_id          => 669,
                    p_value            => :new.formulation_freetext,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.formulation_freetext,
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

            if nvl(:old.migration_drug_term,
                   '-1') <> nvl(:new.migration_drug_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TERM',
                    p_page_id          => 669,
                    p_value            => :new.migration_drug_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_drug_term,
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

            if nvl(:old.migration_drug_code,
                   '-1') <> nvl(:new.migration_drug_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => :new.migration_drug_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_drug_code,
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

            if nvl(:old.d_8_r_1_eu_1_invented_name,
                   '-1') <> nvl(:new.d_8_r_1_eu_1_invented_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_EU_1_INVENTED_NAME',
                    p_page_id          => 640,
                    p_value            => :new.d_8_r_1_eu_1_invented_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_1_invented_name,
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

            if nvl(:old.d_8_r_1_eu_2_scientific_name,
                   '-1') <> nvl(:new.d_8_r_1_eu_2_scientific_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_EU_2_SCIENTIFIC_NAME',
                    p_page_id          => 640,
                    p_value            => :new.d_8_r_1_eu_2_scientific_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_2_scientific_name,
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

            if nvl(:old.condition_type_id,
                   '-1') <> nvl(:new.condition_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONDITION_TYPE_ID',
                    p_page_id          => 669,
                    p_value            => :new.condition_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.condition_type_id,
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

            if nvl(:old.device_name,
                   '-1') <> nvl(:new.device_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_NAME',
                    p_page_id          => 669,
                    p_value            => :new.device_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_name,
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

            if nvl(:old.d_8_r_1_eu_6_container_name,
                   '-1') <> nvl(:new.d_8_r_1_eu_6_container_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_EU_6_CONTAINER_NAME',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_1_eu_6_container_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_6_container_name,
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

            if nvl(:old.d_8_r_1_eu_8_intended_use,
                   '-1') <> nvl(:new.d_8_r_1_eu_8_intended_use,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_EU_8_INTENDED_USE',
                    p_page_id          => 669,
                    p_value            => :new.d_8_r_1_eu_8_intended_use,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_8_intended_use,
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

            if nvl(:old.formulation_freetext_local,
                   '-1') <> nvl(:new.formulation_freetext_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT_LOCAL',
                    p_page_id          => 669,
                    p_value            => :new.formulation_freetext_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.formulation_freetext_local,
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

            if nvl(:old.d_8_r_1_eu_3_trademark_name,
                   '-1') <> nvl(:new.d_8_r_1_eu_3_trademark_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_EU_3_TRADEMARK_NAME',
                    p_page_id          => 640,
                    p_value            => :new.d_8_r_1_eu_3_trademark_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_3_trademark_name,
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

            if nvl(:old.d_8_r_1_eu_4_strength_name,
                   '-1') <> nvl(:new.d_8_r_1_eu_4_strength_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_EU_4_STRENGTH_NAME',
                    p_page_id          => 640,
                    p_value            => :new.d_8_r_1_eu_4_strength_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_4_strength_name,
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

            if nvl(:old.d_8_r_1_eu_5_form_name,
                   '-1') <> nvl(:new.d_8_r_1_eu_5_form_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_EU_5_FORM_NAME',
                    p_page_id          => 640,
                    p_value            => :new.d_8_r_1_eu_5_form_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_8_r_1_eu_5_form_name,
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
            if :old.d_8_r_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_1,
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

            if :old.d_8_r_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_LOCAL',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_1_local,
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

            if :old.d_8_r_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_2A',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_2a,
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

            if :old.d_8_r_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_2B',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_2b,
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

            if :old.d_8_r_3a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_3A',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_3a,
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

            if :old.d_8_r_3b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_3B',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_3b,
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

            if :old.d_8_r_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_4',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_4,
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

            if :old.d_8_r_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_5',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_5,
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

            if :old.d_8_r_6a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6A',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_6a,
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

            if :old.d_8_r_6b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_6b,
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

            if :old.d_8_r_7a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7A',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_7a,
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

            if :old.d_8_r_7b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_7b,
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

            if :old.d_8_r_1_kr_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_KR_1A',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_1_kr_1a,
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
                    p_page_id          => 669,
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

            if :old.d_8_r_1_kr_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_KR_1B',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_1_kr_1b,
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
                    p_page_id          => 669,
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
                    p_page_id          => 669,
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

            if :old.d_8_r_6b_pt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_PT_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_6b_pt_code,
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

            if :old.d_8_r_7b_pt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_PT_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_7b_pt_code,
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

            if :old.d_8_r_6b_hlt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_HLT_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_6b_hlt_code,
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

            if :old.d_8_r_7b_hlt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_HLT_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_7b_hlt_code,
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

            if :old.d_8_r_6b_hlgt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_HLGT_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_6b_hlgt_code,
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

            if :old.d_8_r_7b_hlgt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_HLGT_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_7b_hlgt_code,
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

            if :old.d_8_r_6b_soc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_6B_SOC_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_6b_soc_code,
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

            if :old.d_8_r_7b_soc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_7B_SOC_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_7b_soc_code,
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

            if :old.map_reported_term_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MAP_REPORTED_TERM_ID',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.map_reported_term_id,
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

            if :old.blinded_derived_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BLINDED_DERIVED_FLAG',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.blinded_derived_flag,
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

            if :old.drug_name_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'DRUG_NAME_OVERRIDE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.drug_name_override,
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

            if :old.black_triangle_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BLACK_TRIANGLE_FLAG',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.black_triangle_flag,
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

            if :old.mpid_target_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPID_TARGET_OVERRIDE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpid_target_override,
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

            if :old.phpid_target_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'PHPID_TARGET_OVERRIDE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.phpid_target_override,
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

            if :old.migration_drug_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TYPE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_type,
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

            if :old.atc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATC_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.atc_code,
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

            if :old.formulation_freetext is not null then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.formulation_freetext,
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

            if :old.migration_drug_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TERM',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_term,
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

            if :old.migration_drug_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.d_8_r_1_eu_1_invented_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.d_8_r_1_eu_2_scientific_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.d_8_r_1_eu_3_trademark_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.d_8_r_1_eu_4_strength_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.d_8_r_1_eu_5_form_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.condition_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONDITION_TYPE_ID',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.condition_type_id,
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

            if :old.device_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_NAME',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_name,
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

            if :old.d_8_r_1_eu_6_container_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_EU_6_CONTAINER_NAME',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_1_eu_6_container_name,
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

            if :old.d_8_r_1_eu_8_intended_use is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_8_R_1_EU_8_INTENDED_USE',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_8_r_1_eu_8_intended_use,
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

            if :old.formulation_freetext_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT_LOCAL',
                    p_page_id          => 669,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.formulation_freetext_local,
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

alter trigger halodb.trg_gom_e2br3_d_8_r_audit enable;

