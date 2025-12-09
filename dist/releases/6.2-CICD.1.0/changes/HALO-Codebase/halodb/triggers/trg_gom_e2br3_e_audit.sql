-- liquibase formatted sql
-- changeset HALODB:1764329779239 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_e_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_e_audit.sql:null:1b274b2c500f7355209b961dda73c3808d2995e5:create

create or replace editionable trigger halodb.trg_gom_e2br3_e_audit after
    insert or update or delete on halodb.gom_e2br3_e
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
            if nvl(:old.e_i_1_1a,
                   '-1') <> nvl(:new.e_i_1_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_1_1A',
                    p_page_id          => 620,
                    p_value            => :new.e_i_1_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_1_1a,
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

            if nvl(:old.e_i_1_1b,
                   '-1') <> nvl(:new.e_i_1_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_1_1B',
                    p_page_id          => 620,
                    p_value            => :new.e_i_1_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_1_1b,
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

            if nvl(:old.e_i_1_2,
                   '-1') <> nvl(:new.e_i_1_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_1_2',
                    p_page_id          => 620,
                    p_value            => :new.e_i_1_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_1_2,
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

            if nvl(:old.e_i_2_1a,
                   '-1') <> nvl(:new.e_i_2_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1A',
                    p_page_id          => 620,
                    p_value            => :new.e_i_2_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1a,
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

            if nvl(:old.e_i_2_1b,
                   '-1') <> nvl(:new.e_i_2_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B',
                    p_page_id          => 620,
                    p_value            => :new.e_i_2_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1b,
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

            if nvl(:old.e_i_3_1,
                   '-1') <> nvl(:new.e_i_3_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_1',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_1,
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

            if nvl(:old.e_i_3_2a,
                   '-1') <> nvl(:new.e_i_3_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2A',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_2a,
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

            if nvl(:old.e_i_3_2b,
                   '-1') <> nvl(:new.e_i_3_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2B',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_2b,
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

            if nvl(:old.e_i_3_2c,
                   '-1') <> nvl(:new.e_i_3_2c,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2C',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_2c,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_2c,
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

            if nvl(:old.e_i_4,
                   '-1') <> nvl(:new.e_i_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_4',
                    p_page_id          => 620,
                    p_value            => :new.e_i_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_4,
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

            if nvl(:old.e_i_5,
                   '-1') <> nvl(:new.e_i_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_5',
                    p_page_id          => 620,
                    p_value            => :new.e_i_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_5,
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

            if nvl(:old.e_i_6a,
                   '-1') <> nvl(:new.e_i_6a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_6A',
                    p_page_id          => 620,
                    p_value            => :new.e_i_6a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_6a,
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

            if nvl(:old.e_i_6b,
                   '-1') <> nvl(:new.e_i_6b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_6B',
                    p_page_id          => 620,
                    p_value            => :new.e_i_6b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_6b,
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

            if nvl(:old.e_i_7,
                   '-1') <> nvl(:new.e_i_7,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_7',
                    p_page_id          => 620,
                    p_value            => :new.e_i_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_7,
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

            if nvl(:old.e_i_8,
                   '-1') <> nvl(:new.e_i_8,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_8',
                    p_page_id          => 620,
                    p_value            => :new.e_i_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_8,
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

            if nvl(:old.e_i_3_2d,
                   '-1') <> nvl(:new.e_i_3_2d,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2D',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_2d,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_2d,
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

            if nvl(:old.e_i_3_2e,
                   '-1') <> nvl(:new.e_i_3_2e,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2E',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_2e,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_2e,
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

            if nvl(:old.e_i_3_2f,
                   '-1') <> nvl(:new.e_i_3_2f,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2F',
                    p_page_id          => 620,
                    p_value            => :new.e_i_3_2f,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_3_2f,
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

            if nvl(:old.e_i_9,
                   '-1') <> nvl(:new.e_i_9,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_9',
                    p_page_id          => 620,
                    p_value            => :new.e_i_9,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_9,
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

            if nvl(:old.uuid,
                   '-1') <> nvl(:new.uuid,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UUID',
                    p_page_id          => 620,
                    p_value            => :new.uuid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.uuid,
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

            if nvl(:old.e_i_intensity,
                   '-1') <> nvl(:new.e_i_intensity,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_INTENSITY',
                    p_page_id          => 620,
                    p_value            => :new.e_i_intensity,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_intensity,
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

            if nvl(:old.treatment_possible_flag,
                   '-1') <> nvl(:new.treatment_possible_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_POSSIBLE_FLAG',
                    p_page_id          => 620,
                    p_value            => :new.treatment_possible_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.treatment_possible_flag,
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

            if nvl(:old.treatment_description_text,
                   '-1') <> nvl(:new.treatment_description_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_DESCRIPTION_TEXT',
                    p_page_id          => 620,
                    p_value            => :new.treatment_description_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.treatment_description_text,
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
                    p_page_id          => 620,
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

            if nvl(:old.e_i_onset_latency,
                   '-1') <> nvl(:new.e_i_onset_latency,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_ONSET_LATENCY',
                    p_page_id          => 620,
                    p_value            => :new.e_i_onset_latency,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_onset_latency,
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

            if nvl(:old.e_i_2_1b_pt_code,
                   '-1') <> nvl(:new.e_i_2_1b_pt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_PT_CODE',
                    p_page_id          => 620,
                    p_value            => :new.e_i_2_1b_pt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1b_pt_code,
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

            if nvl(:old.e_i_2_1b_hlt_code,
                   '-1') <> nvl(:new.e_i_2_1b_hlt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_HLT_CODE',
                    p_page_id          => 620,
                    p_value            => :new.e_i_2_1b_hlt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1b_hlt_code,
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

            if nvl(:old.e_i_2_1b_hlgt_code,
                   '-1') <> nvl(:new.e_i_2_1b_hlgt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_HLGT_CODE',
                    p_page_id          => 620,
                    p_value            => :new.e_i_2_1b_hlgt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1b_hlgt_code,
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

            if nvl(:old.e_i_2_1b_soc_code,
                   '-1') <> nvl(:new.e_i_2_1b_soc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_SOC_CODE',
                    p_page_id          => 620,
                    p_value            => :new.e_i_2_1b_soc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1b_soc_code,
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

            if nvl(:old.seriousnessmild,
                   '-1') <> nvl(:new.seriousnessmild,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SERIOUSNESSMILD',
                    p_page_id          => 620,
                    p_value            => :new.seriousnessmild,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seriousnessmild,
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

            if nvl(:old.seriousnessuncomfortable,
                   '-1') <> nvl(:new.seriousnessuncomfortable,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SERIOUSNESSUNCOMFORTABLE',
                    p_page_id          => 620,
                    p_value            => :new.seriousnessuncomfortable,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seriousnessuncomfortable,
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

            if nvl(:old.seriousnessaffectlifestyle,
                   '-1') <> nvl(:new.seriousnessaffectlifestyle,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SERIOUSNESSAFFECTLIFESTYLE',
                    p_page_id          => 620,
                    p_value            => :new.seriousnessaffectlifestyle,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seriousnessaffectlifestyle,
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

            if nvl(:old.alert_term,
                   '-1') <> nvl(:new.alert_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ALERT_TERM',
                    p_page_id          => 620,
                    p_value            => :new.alert_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.alert_term,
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

            if nvl(:old.always_serious_term,
                   '-1') <> nvl(:new.always_serious_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ALWAYS_SERIOUS_TERM',
                    p_page_id          => 620,
                    p_value            => :new.always_serious_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.always_serious_term,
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

            if nvl(:old.sequelae_freetext,
                   '-1') <> nvl(:new.sequelae_freetext,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQUELAE_FREETEXT',
                    p_page_id          => 620,
                    p_value            => :new.sequelae_freetext,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sequelae_freetext,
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

            if nvl(:old.sort_order,
                   '-1') <> nvl(:new.sort_order,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SORT_ORDER',
                    p_page_id          => 620,
                    p_value            => :new.sort_order,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sort_order,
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

            if nvl(:old.is_infection,
                   '-1') <> nvl(:new.is_infection,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IS_INFECTION',
                    p_page_id          => 620,
                    p_value            => :new.is_infection,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.is_infection,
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

            if nvl(:old.e_i_intensity_local,
                   '-1') <> nvl(:new.e_i_intensity_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_INTENSITY_LOCAL',
                    p_page_id          => 620,
                    p_value            => :new.e_i_intensity_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_intensity_local,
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
            --if nvl(:OLD.E_I_1_2_LOCAL, '-1') <> nvl(:NEW.E_I_1_2_LOCAL, '-1') then HALO.GET_AUDIT_VALUES(p_source_name => 'E_I_1_2_LOCAL', p_page_id => 620, p_value => :NEW.E_I_1_2_LOCAL, p_decode_value => decode_value, p_label => decode_label, p_value_old => :OLD.E_I_1_2_LOCAL, p_interactive_grid => 0, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , decode_value, :NEW.master_id, record_version, decode_value_old); end if;
            if nvl(:old.e_i_onset_latency_local,
                   '-1') <> nvl(:new.e_i_onset_latency_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_ONSET_LATENCY_LOCAL',
                    p_page_id          => 620,
                    p_value            => :new.e_i_onset_latency_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_onset_latency_local,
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

            if nvl(:old.sequelae_freetext_local,
                   '-1') <> nvl(:new.sequelae_freetext_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQUELAE_FREETEXT_LOCAL',
                    p_page_id          => 620,
                    p_value            => :new.sequelae_freetext_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sequelae_freetext_local,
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

            if nvl(:old.treatment_description_text_local,
                   '-1') <> nvl(:new.treatment_description_text_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_DESCRIPTION_TEXT_LOCAL',
                    p_page_id          => 620,
                    p_value            => :new.treatment_description_text_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.treatment_description_text_local,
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

            if nvl(:old.treatment_period,
                   '-1') <> nvl(:new.treatment_period,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_PERIOD',
                    p_page_id          => 620,
                    p_value            => :new.treatment_period,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.treatment_period,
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

            if nvl(:old.symptom,
                   '-1') <> nvl(:new.symptom,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SYMPTOM',
                    p_page_id          => 620,
                    p_value            => :new.symptom,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.symptom,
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

            if nvl(:old.symptom_local,
                   '-1') <> nvl(:new.symptom_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SYMPTOM_LOCAL',
                    p_page_id          => 620,
                    p_value            => :new.symptom_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.symptom_local,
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
                    p_page_id          => 620,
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

            if nvl(:old.hospital_name,
                   '-1') <> nvl(:new.hospital_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITAL_NAME',
                    p_page_id          => 620,
                    p_value            => :new.hospital_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospital_name,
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

            if nvl(:old.hospital_city,
                   '-1') <> nvl(:new.hospital_city,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITAL_CITY',
                    p_page_id          => 620,
                    p_value            => :new.hospital_city,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospital_city,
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

            if nvl(:old.hospital_state,
                   '-1') <> nvl(:new.hospital_state,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITAL_STATE',
                    p_page_id          => 620,
                    p_value            => :new.hospital_state,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospital_state,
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

            if nvl(:old.hospitalization_start_date,
                   '-1') <> nvl(:new.hospitalization_start_date,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_START_DATE',
                    p_page_id          => 620,
                    p_value            => :new.hospitalization_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospitalization_start_date,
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

            if nvl(:old.hospitalization_end_date,
                   '-1') <> nvl(:new.hospitalization_end_date,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_END_DATE',
                    p_page_id          => 620,
                    p_value            => :new.hospitalization_end_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospitalization_end_date,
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

            if nvl(:old.hospitalization_duration,
                   '-1') <> nvl(:new.hospitalization_duration,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_DURATION',
                    p_page_id          => 620,
                    p_value            => :new.hospitalization_duration,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospitalization_duration,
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

            if nvl(:old.hospitalization_duration_unit,
                   '-1') <> nvl(:new.hospitalization_duration_unit,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_DURATION_UNIT',
                    p_page_id          => 620,
                    p_value            => :new.hospitalization_duration_unit,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hospitalization_duration_unit,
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

            if nvl(:old.fda_e_i_3_2h,
                   '-1') <> nvl(:new.fda_e_i_3_2h,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FDA_E_I_3_2H',
                    p_page_id          => 620,
                    p_value            => :new.fda_e_i_3_2h,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fda_e_i_3_2h,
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
            --if nvl(:OLD.TREATMENT_PERIOD, '-1') <> nvl(:NEW.TREATMENT_PERIOD, '-1') then HALO.GET_AUDIT_VALUES(p_source_name => 'TREATMENT_PERIOD', p_page_id => 620, p_value => :NEW.TREATMENT_PERIOD, p_decode_value => decode_value, p_label => decode_label, p_value_old => :OLD.TREATMENT_PERIOD, p_interactive_grid => 0, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , decode_value, :NEW.master_id, record_version, decode_value_old); end if;			
            if nvl(:old.hosp_auto_calc_yes_no,
                   '-1') <> nvl(:new.hosp_auto_calc_yes_no,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOSP_AUTO_CALC_YES_NO',
                    p_page_id          => 620,
                    p_value            => :new.hosp_auto_calc_yes_no,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hosp_auto_calc_yes_no,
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
            if :old.e_i_1_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_1_1A',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_1_1a,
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

            if :old.e_i_2_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1b,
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

            if :old.e_i_1_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_1_1B',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_1_1b,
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

            if :old.e_i_1_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_1_2',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_1_2,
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

            if :old.e_i_2_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1A',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1a,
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

            if :old.e_i_3_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_1',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_1,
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

            if :old.e_i_3_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2A',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_2a,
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

            if :old.e_i_3_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2B',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_2b,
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

            if :old.e_i_3_2c is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2C',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_2c,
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

            if :old.e_i_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_4',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_4,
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

            if :old.e_i_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_5',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_5,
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

            if :old.e_i_6a is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_6A',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_6a,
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

            if :old.e_i_6b is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_6B',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_6b,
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

            if :old.e_i_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_7',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_7,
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

            if :old.e_i_8 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_8',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_8,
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

            if :old.e_i_3_2d is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2D',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_2d,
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

            if :old.e_i_3_2e is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2E',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_2e,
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

            if :old.e_i_intensity is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_INTENSITY',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_intensity,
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

            if :old.e_i_3_2f is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_3_2F',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_3_2f,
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

            if :old.e_i_9 is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_9',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_9,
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

            if :old.uuid is not null then
                halo.get_audit_values(
                    p_source_name      => 'UUID',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.uuid,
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

            if :old.treatment_possible_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_POSSIBLE_FLAG',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.treatment_possible_flag,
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

            if :old.treatment_description_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_DESCRIPTION_TEXT',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.treatment_description_text,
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
                    p_page_id          => 620,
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

            if :old.e_i_onset_latency is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_ONSET_LATENCY',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_onset_latency,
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

            if :old.e_i_2_1b_pt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_PT_CODE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1b_pt_code,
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

            if :old.e_i_2_1b_hlt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_HLT_CODE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1b_hlt_code,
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

            if :old.e_i_2_1b_hlgt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_HLGT_CODE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1b_hlgt_code,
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

            if :old.e_i_2_1b_soc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B_SOC_CODE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1b_soc_code,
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

            if :old.seriousnessmild is not null then
                halo.get_audit_values(
                    p_source_name      => 'SERIOUSNESSMILD',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seriousnessmild,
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

            if :old.seriousnessuncomfortable is not null then
                halo.get_audit_values(
                    p_source_name      => 'SERIOUSNESSUNCOMFORTABLE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seriousnessuncomfortable,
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

            if :old.seriousnessaffectlifestyle is not null then
                halo.get_audit_values(
                    p_source_name      => 'SERIOUSNESSAFFECTLIFESTYLE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seriousnessaffectlifestyle,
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

            if :old.sort_order is not null then
                halo.get_audit_values(
                    p_source_name      => 'SORT_ORDER',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sort_order,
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

            if :old.alert_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'ALERT_TERM',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.alert_term,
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

            if :old.always_serious_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'ALWAYS_SERIOUS_TERM',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.always_serious_term,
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

            if :old.sequelae_freetext is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQUELAE_FREETEXT',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sequelae_freetext,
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

            if :old.is_infection is not null then
                halo.get_audit_values(
                    p_source_name      => 'IS_INFECTION',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.is_infection,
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
            --if :OLD.E_I_1_2_LOCAL is not null then HALO.GET_AUDIT_VALUES(p_source_name => 'E_I_1_2_LOCAL', p_page_id => 620, p_value => null, p_decode_value => decode_value, p_label => decode_label, p_interactive_grid => 0, p_value_old => :OLD.E_I_1_2_LOCAL, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , '[Deleted]', :OLD.master_id, record_version, decode_value_old); end if;
            if :old.e_i_intensity_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_INTENSITY_LOCAL',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_intensity_local,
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

            if :old.e_i_onset_latency_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_ONSET_LATENCY_LOCAL',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_onset_latency_local,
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

            if :old.sequelae_freetext_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQUELAE_FREETEXT_LOCAL',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sequelae_freetext_local,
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

            if :old.treatment_description_text_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_DESCRIPTION_TEXT_LOCAL',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.treatment_description_text_local,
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

            if :old.treatment_period is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREATMENT_PERIOD',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.treatment_period,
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

            if :old.symptom is not null then
                halo.get_audit_values(
                    p_source_name      => 'SYMPTOM',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.symptom,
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

            if :old.symptom_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'SYMPTOM_LOCAL',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.symptom_local,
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
                    p_page_id          => 620,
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

            if :old.hospital_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITAL_NAME',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospital_name,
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

            if :old.hospital_city is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITAL_CITY',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospital_city,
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

            if :old.hospital_state is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITAL_STATE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospital_state,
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

            if :old.hospitalization_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_START_DATE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospitalization_start_date,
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

            if :old.hospitalization_end_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_END_DATE',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospitalization_end_date,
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

            if :old.hospitalization_duration is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_DURATION',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospitalization_duration,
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

            if :old.hospitalization_duration_unit is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSPITALIZATION_DURATION_UNIT',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hospitalization_duration_unit,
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

            if :old.fda_e_i_3_2h is not null then
                halo.get_audit_values(
                    p_source_name      => 'FDA_E_I_3_2H',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fda_e_i_3_2h,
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

            if :old.hosp_auto_calc_yes_no is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOSP_AUTO_CALC_YES_NO',
                    p_page_id          => 620,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hosp_auto_calc_yes_no,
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

alter trigger halodb.trg_gom_e2br3_e_audit enable;

