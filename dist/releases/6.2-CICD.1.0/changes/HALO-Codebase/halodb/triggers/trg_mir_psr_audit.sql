-- liquibase formatted sql
-- changeset HALODB:1764329853320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_audit.sql:null:bb6b0ed10ba5c883d64c808050ac6bde3254c6f6:create

create or replace editionable trigger halodb.trg_mir_psr_audit after
    insert or update or delete on halodb.mir_psr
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
            if nvl(:old.mir_psr_type_id,
                   '-1') <> nvl(:new.mir_psr_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PSR_TYPE_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_psr_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_psr_type_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.stage_based_on_id,
                   '-1') <> nvl(:new.stage_based_on_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STAGE_BASED_ON_ID',
                    p_page_id          => 241,
                    p_value            => :new.stage_based_on_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.stage_based_on_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.submission_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.submission_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'SUBMISSION_DATE',
                    p_page_id          => 241,
                    p_value            => :new.submission_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.submission_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.period_from,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.period_from,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'PERIOD_FROM',
                    p_page_id          => 241,
                    p_value            => :new.period_from,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.period_from,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.period_to,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.period_to,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'PERIOD_TO',
                    p_page_id          => 241,
                    p_value            => :new.period_to,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.period_to,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.contact_first_name,
                   '-1') <> nvl(:new.contact_first_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONTACT_FIRST_NAME',
                    p_page_id          => 241,
                    p_value            => :new.contact_first_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.contact_first_name,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.contact_last_name,
                   '-1') <> nvl(:new.contact_last_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONTACT_LAST_NAME',
                    p_page_id          => 241,
                    p_value            => :new.contact_last_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.contact_last_name,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.contact_email,
                   '-1') <> nvl(:new.contact_email,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONTACT_EMAIL',
                    p_page_id          => 241,
                    p_value            => :new.contact_email,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.contact_email,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.device_model,
                   '-1') <> nvl(:new.device_model,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_MODEL',
                    p_page_id          => 241,
                    p_value            => :new.device_model,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_model,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.manufacturer,
                   '-1') <> nvl(:new.manufacturer,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MANUFACTURER',
                    p_page_id          => 241,
                    p_value            => :new.manufacturer,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.manufacturer,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.rationale_type_id,
                   '-1') <> nvl(:new.rationale_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RATIONALE_TYPE_ID',
                    p_page_id          => 241,
                    p_value            => :new.rationale_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.rationale_type_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fsca_mfr_internal_num,
                   '-1') <> nvl(:new.fsca_mfr_internal_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_MFR_INTERNAL_NUM',
                    p_page_id          => 241,
                    p_value            => :new.fsca_mfr_internal_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fsca_mfr_internal_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.fsca_eudamed_num,
                   '-1') <> nvl(:new.fsca_eudamed_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_EUDAMED_NUM',
                    p_page_id          => 241,
                    p_value            => :new.fsca_eudamed_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fsca_eudamed_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dsvg_ref,
                   '-1') <> nvl(:new.dsvg_ref,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DSVG_REF',
                    p_page_id          => 241,
                    p_value            => :new.dsvg_ref,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dsvg_ref,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_based_rationale,
                   '-1') <> nvl(:new.mir_based_rationale,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_BASED_RATIONALE',
                    p_page_id          => 241,
                    p_value            => :new.mir_based_rationale,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_based_rationale,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_psr_imdrf_codes,
                   '-1') <> nvl(:new.mir_psr_imdrf_codes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PSR_IMDRF_CODES',
                    p_page_id          => 241,
                    p_value            => :new.mir_psr_imdrf_codes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_psr_imdrf_codes,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.imdrf_missing_narrative,
                   '-1') <> nvl(:new.imdrf_missing_narrative,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_MISSING_NARRATIVE',
                    p_page_id          => 241,
                    p_value            => :new.imdrf_missing_narrative,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_missing_narrative,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.requested_frequency,
                   '-1') <> nvl(:new.requested_frequency,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REQUESTED_FREQUENCY',
                    p_page_id          => 241,
                    p_value            => :new.requested_frequency,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.requested_frequency,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.requested_frequency_rationale,
                   '-1') <> nvl(:new.requested_frequency_rationale,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REQUESTED_FREQUENCY_RATIONALE',
                    p_page_id          => 241,
                    p_value            => :new.requested_frequency_rationale,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.requested_frequency_rationale,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.important_change,
                   '-1') <> nvl(:new.important_change,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPORTANT_CHANGE',
                    p_page_id          => 241,
                    p_value            => :new.important_change,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.important_change,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.important_change_rationale,
                   '-1') <> nvl(:new.important_change_rationale,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPORTANT_CHANGE_RATIONALE',
                    p_page_id          => 241,
                    p_value            => :new.important_change_rationale,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.important_change_rationale,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mfr_analysis_changes,
                   '-1') <> nvl(:new.mfr_analysis_changes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MFR_ANALYSIS_CHANGES',
                    p_page_id          => 241,
                    p_value            => :new.mfr_analysis_changes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mfr_analysis_changes,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.relevant_documentation_att,
                   '-1') <> nvl(:new.relevant_documentation_att,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RELEVANT_DOCUMENTATION_ATT',
                    p_page_id          => 241,
                    p_value            => :new.relevant_documentation_att,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.relevant_documentation_att,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.gmdn_code,
                   '-1') <> nvl(:new.gmdn_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GMDN_CODE',
                    p_page_id          => 241,
                    p_value            => :new.gmdn_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.gmdn_code,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.psr_ref_num,
                   '-1') <> nvl(:new.psr_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PSR_REF_NUM',
                    p_page_id          => 241,
                    p_value            => :new.psr_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.psr_ref_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.mir_psr_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PSR_TYPE_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_psr_type_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.stage_based_on_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'STAGE_BASED_ON_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.stage_based_on_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.submission_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUBMISSION_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.submission_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.period_from is not null then
                halo.get_audit_values(
                    p_source_name      => 'PERIOD_FROM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.period_from,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.period_to is not null then
                halo.get_audit_values(
                    p_source_name      => 'PERIOD_TO',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.period_to,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.contact_first_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONTACT_FIRST_NAME',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.contact_first_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.contact_last_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONTACT_LAST_NAME',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.contact_last_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.contact_email is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONTACT_EMAIL',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.contact_email,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.device_model is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_MODEL',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_model,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.manufacturer is not null then
                halo.get_audit_values(
                    p_source_name      => 'MANUFACTURER',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.manufacturer,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.rationale_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'RATIONALE_TYPE_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.rationale_type_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fsca_mfr_internal_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_MFR_INTERNAL_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fsca_mfr_internal_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.fsca_eudamed_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_EUDAMED_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fsca_eudamed_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dsvg_ref is not null then
                halo.get_audit_values(
                    p_source_name      => 'DSVG_REF',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dsvg_ref,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_based_rationale is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_BASED_RATIONALE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_based_rationale,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_psr_imdrf_codes is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PSR_IMDRF_CODES',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_psr_imdrf_codes,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.imdrf_missing_narrative is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_MISSING_NARRATIVE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_missing_narrative,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.requested_frequency is not null then
                halo.get_audit_values(
                    p_source_name      => 'REQUESTED_FREQUENCY',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.requested_frequency,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.requested_frequency_rationale is not null then
                halo.get_audit_values(
                    p_source_name      => 'REQUESTED_FREQUENCY_RATIONALE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.requested_frequency_rationale,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.important_change is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPORTANT_CHANGE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.important_change,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.important_change_rationale is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPORTANT_CHANGE_RATIONALE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.important_change_rationale,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mfr_analysis_changes is not null then
                halo.get_audit_values(
                    p_source_name      => 'MFR_ANALYSIS_CHANGES',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mfr_analysis_changes,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.relevant_documentation_att is not null then
                halo.get_audit_values(
                    p_source_name      => 'RELEVANT_DOCUMENTATION_ATT',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.relevant_documentation_att,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.gmdn_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'GMDN_CODE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.gmdn_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.psr_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'PSR_REF_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.psr_ref_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_mir_psr_audit enable;

