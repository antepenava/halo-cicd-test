-- liquibase formatted sql
-- changeset HALODB:1764329859111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_similar_incidents_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_similar_incidents_audit.sql:null:db014f95c36d4be283800e35b462f0f1483f7c47:create

create or replace editionable trigger halodb.trg_mir_similar_incidents_audit after
    insert or update or delete on halodb.mir_similar_incidents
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
            if nvl(:old.mir_time_period_sid_id,
                   '-1') <> nvl(:new.mir_time_period_sid_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_SID_ID',
                    p_page_id          => 247,
                    p_value            => :new.mir_time_period_sid_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_time_period_sid_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_time_period_n1_sid_id,
                   '-1') <> nvl(:new.mir_time_period_n1_sid_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_N1_SID_ID',
                    p_page_id          => 247,
                    p_value            => :new.mir_time_period_n1_sid_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_time_period_n1_sid_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_time_period_n2_sid_id,
                   '-1') <> nvl(:new.mir_time_period_n2_sid_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_N2_SID_ID',
                    p_page_id          => 247,
                    p_value            => :new.mir_time_period_n2_sid_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_time_period_n2_sid_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_time_period_n3_sid_id,
                   '-1') <> nvl(:new.mir_time_period_n3_sid_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_N3_SID_ID',
                    p_page_id          => 247,
                    p_value            => :new.mir_time_period_n3_sid_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_time_period_n3_sid_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_other_repg_codes_text,
                   '-1') <> nvl(:new.similar_inc_other_repg_codes_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_REPG_CODES_TEXT',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_other_repg_codes_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_other_repg_codes_text,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_md_codes_choice1_code,
                   '-1') <> nvl(:new.similar_inc_md_codes_choice1_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_MD_CODES_CHOICE1_CODE',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_md_codes_choice1_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_md_codes_choice1_code,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_md_codes_choice1_term,
                   '-1') <> nvl(:new.similar_inc_md_codes_choice1_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_MD_CODES_CHOICE1_TERM',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_md_codes_choice1_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_md_codes_choice1_term,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_root_cause_codes_choice1_code,
                   '-1') <> nvl(:new.similar_inc_root_cause_codes_choice1_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_ROOT_CAUSE_CODES_CHOICE1_CODE',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_root_cause_codes_choice1_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_root_cause_codes_choice1_code,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_root_cause_codes_choice1_term,
                   '-1') <> nvl(:new.similar_inc_root_cause_codes_choice1_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_ROOT_CAUSE_CODES_CHOICE1_TERM',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_root_cause_codes_choice1_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_root_cause_codes_choice1_term,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_other_in_house_codes_text,
                   '-1') <> nvl(:new.similar_inc_other_in_house_codes_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_IN_HOUSE_CODES_TEXT',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_other_in_house_codes_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_other_in_house_codes_text,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_variant,
                   '-1') <> nvl(:new.similar_variant,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_VARIANT',
                    p_page_id          => 247,
                    p_value            => :new.similar_variant,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_variant,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_variant_details,
                   '-1') <> nvl(:new.similar_variant_details,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_VARIANT_DETAILS',
                    p_page_id          => 247,
                    p_value            => :new.similar_variant_details,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_variant_details,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.number_based_on,
                   '-1') <> nvl(:new.number_based_on,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NUMBER_BASED_ON',
                    p_page_id          => 247,
                    p_value            => :new.number_based_on,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.number_based_on,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.how_were_determined,
                   '-1') <> nvl(:new.how_were_determined,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HOW_WERE_DETERMINED',
                    p_page_id          => 247,
                    p_value            => :new.how_were_determined,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.how_were_determined,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_imdrf_codes_annex_a_flag,
                   '-1') <> nvl(:new.similar_inc_imdrf_codes_annex_a_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_IMDRF_CODES_ANNEX_A_FLAG',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_imdrf_codes_annex_a_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_imdrf_codes_annex_a_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_imdrf_codes_annex_c_flag,
                   '-1') <> nvl(:new.similar_inc_imdrf_codes_annex_c_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_IMDRF_CODES_ANNEX_C_FLAG',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_imdrf_codes_annex_c_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_imdrf_codes_annex_c_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_other_repg_codes_flag,
                   '-1') <> nvl(:new.similar_inc_other_repg_codes_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_REPG_CODES_FLAG',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_other_repg_codes_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_other_repg_codes_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.similar_inc_other_in_house_codes,
                   '-1') <> nvl(:new.similar_inc_other_in_house_codes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_IN_HOUSE_CODES',
                    p_page_id          => 247,
                    p_value            => :new.similar_inc_other_in_house_codes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.similar_inc_other_in_house_codes,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.mir_time_period_sid_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_SID_ID',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_time_period_sid_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_time_period_n1_sid_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_N1_SID_ID',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_time_period_n1_sid_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_time_period_n2_sid_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_N2_SID_ID',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_time_period_n2_sid_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_time_period_n3_sid_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TIME_PERIOD_N3_SID_ID',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_time_period_n3_sid_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_other_repg_codes_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_REPG_CODES_TEXT',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_other_repg_codes_text,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_md_codes_choice1_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_MD_CODES_CHOICE1_CODE',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_md_codes_choice1_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_md_codes_choice1_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_MD_CODES_CHOICE1_TERM',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_md_codes_choice1_term,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_root_cause_codes_choice1_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_ROOT_CAUSE_CODES_CHOICE1_CODE',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_root_cause_codes_choice1_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_root_cause_codes_choice1_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_ROOT_CAUSE_CODES_CHOICE1_TERM',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_root_cause_codes_choice1_term,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_other_in_house_codes_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_IN_HOUSE_CODES_TEXT',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_other_in_house_codes_text,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_variant is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_VARIANT',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_variant,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_variant_details is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_VARIANT_DETAILS',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_variant_details,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.number_based_on is not null then
                halo.get_audit_values(
                    p_source_name      => 'NUMBER_BASED_ON',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.number_based_on,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.how_were_determined is not null then
                halo.get_audit_values(
                    p_source_name      => 'HOW_WERE_DETERMINED',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.how_were_determined,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_imdrf_codes_annex_a_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_IMDRF_CODES_ANNEX_A_FLAG',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_imdrf_codes_annex_a_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_imdrf_codes_annex_c_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_IMDRF_CODES_ANNEX_C_FLAG',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_imdrf_codes_annex_c_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_other_repg_codes_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_REPG_CODES_FLAG',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_other_repg_codes_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.similar_inc_other_in_house_codes is not null then
                halo.get_audit_values(
                    p_source_name      => 'SIMILAR_INC_OTHER_IN_HOUSE_CODES',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.similar_inc_other_in_house_codes,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_mir_similar_incidents_audit enable;

