-- liquibase formatted sql
-- changeset HALODB:1764329880297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_sae_batch_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_sae_batch_audit.sql:null:98dd98825453e1dd6b5ad06189d14b786431b7c8:create

create or replace editionable trigger halodb.trg_sae_batch_audit after
    insert or update or delete on halodb.sae_batch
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
            if nvl(:old.sae_identifier,
                   '-1') <> nvl(:new.sae_identifier,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SAE_IDENTIFIER',
                    p_page_id          => 241,
                    p_value            => :new.sae_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sae_identifier,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.gbni_clinical_investigation,
                   '-1') <> nvl(:new.gbni_clinical_investigation,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GBNI_CLINICAL_INVESTIGATION',
                    p_page_id          => 241,
                    p_value            => :new.gbni_clinical_investigation,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.gbni_clinical_investigation,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.eudamed_id,
                   '-1') <> nvl(:new.eudamed_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EUDAMED_ID',
                    p_page_id          => 241,
                    p_value            => :new.eudamed_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.eudamed_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.ci_title,
                   '-1') <> nvl(:new.ci_title,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CI_TITLE',
                    p_page_id          => 241,
                    p_value            => :new.ci_title,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ci_title,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.cip_number,
                   '-1') <> nvl(:new.cip_number,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CIP_NUMBER',
                    p_page_id          => 241,
                    p_value            => :new.cip_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.cip_number,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.report_type,
                   '-1') <> nvl(:new.report_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_TYPE',
                    p_page_id          => 241,
                    p_value            => :new.report_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.report_type,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reporting_period_quarter,
                   '-1') <> nvl(:new.reporting_period_quarter,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REPORTING_PERIOD_QUARTER',
                    p_page_id          => 241,
                    p_value            => :new.reporting_period_quarter,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporting_period_quarter,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reporting_period_annual,
                   '-1') <> nvl(:new.reporting_period_annual,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REPORTING_PERIOD_ANNUAL',
                    p_page_id          => 241,
                    p_value            => :new.reporting_period_annual,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporting_period_annual,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mhra_ci_id,
                   '-1') <> nvl(:new.mhra_ci_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MHRA_CI_ID',
                    p_page_id          => 241,
                    p_value            => :new.mhra_ci_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mhra_ci_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.org_name,
                   '-1') <> nvl(:new.org_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORG_NAME',
                    p_page_id          => 241,
                    p_value            => :new.org_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.org_name,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

            if nvl(:old.reference_numbers,
                   '-1') <> nvl(:new.reference_numbers,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REFERENCE_NUMBERS',
                    p_page_id          => 241,
                    p_value            => :new.reference_numbers,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reference_numbers,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reference_member_states,
                   '-1') <> nvl(:new.reference_member_states,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REFERENCE_MEMBER_STATES',
                    p_page_id          => 241,
                    p_value            => :new.reference_member_states,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reference_member_states,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.patient_enrolled_to_date,
                   '-1') <> nvl(:new.patient_enrolled_to_date,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ENROLLED_TO_DATE',
                    p_page_id          => 241,
                    p_value            => :new.patient_enrolled_to_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_enrolled_to_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.devices_used_to_date,
                   '-1') <> nvl(:new.devices_used_to_date,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICES_USED_TO_DATE',
                    p_page_id          => 241,
                    p_value            => :new.devices_used_to_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.devices_used_to_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.devices_used_to_date_per_country,
                   '-1') <> nvl(:new.devices_used_to_date_per_country,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICES_USED_TO_DATE_PER_COUNTRY',
                    p_page_id          => 241,
                    p_value            => :new.devices_used_to_date_per_country,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.devices_used_to_date_per_country,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.patient_enrolled_to_date_per_country,
                   '-1') <> nvl(:new.patient_enrolled_to_date_per_country,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ENROLLED_TO_DATE_PER_COUNTRY',
                    p_page_id          => 241,
                    p_value            => :new.patient_enrolled_to_date_per_country,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_enrolled_to_date_per_country,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.report_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.report_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_DATE',
                    p_page_id          => 241,
                    p_value            => :new.report_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.report_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.device_type,
                   '-1') <> nvl(:new.device_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_TYPE',
                    p_page_id          => 241,
                    p_value            => :new.device_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_type,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.model_num,
                   '-1') <> nvl(:new.model_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MODEL_NUM',
                    p_page_id          => 241,
                    p_value            => :new.model_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.model_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.iras_project_id,
                   '-1') <> nvl(:new.iras_project_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IRAS_PROJECT_ID',
                    p_page_id          => 241,
                    p_value            => :new.iras_project_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.iras_project_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.sae_identifier is not null then
                halo.get_audit_values(
                    p_source_name      => 'SAE_IDENTIFIER',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sae_identifier,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.gbni_clinical_investigation is not null then
                halo.get_audit_values(
                    p_source_name      => 'GBNI_CLINICAL_INVESTIGATION',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.gbni_clinical_investigation,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.eudamed_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'EUDAMED_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.eudamed_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.ci_title is not null then
                halo.get_audit_values(
                    p_source_name      => 'CI_TITLE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ci_title,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.cip_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'CIP_NUMBER',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.cip_number,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.report_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_TYPE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.report_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reporting_period_quarter is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTING_PERIOD_QUARTER',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporting_period_quarter,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reporting_period_annual is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTING_PERIOD_ANNUAL',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporting_period_annual,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mhra_ci_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MHRA_CI_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mhra_ci_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.org_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORG_NAME',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.org_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

            if :old.reference_numbers is not null then
                halo.get_audit_values(
                    p_source_name      => 'REFERENCE_NUMBERS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reference_numbers,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reference_member_states is not null then
                halo.get_audit_values(
                    p_source_name      => 'REFERENCE_MEMBER_STATES',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reference_member_states,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.patient_enrolled_to_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ENROLLED_TO_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_enrolled_to_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.devices_used_to_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICES_USED_TO_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.devices_used_to_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.devices_used_to_date_per_country is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICES_USED_TO_DATE_PER_COUNTRY',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.devices_used_to_date_per_country,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.patient_enrolled_to_date_per_country is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ENROLLED_TO_DATE_PER_COUNTRY',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_enrolled_to_date_per_country,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.report_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.report_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.device_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_TYPE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.model_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'MODEL_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.model_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.iras_project_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'IRAS_PROJECT_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.iras_project_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_sae_batch_audit enable;

