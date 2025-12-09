-- liquibase formatted sql
-- changeset HALODB:1764329882681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_trend_batch_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_trend_batch_audit.sql:null:d17e40eebca9ccdd5d4c3bb2ca1e2ee6ff5aab82:create

create or replace editionable trigger halodb.trg_trend_batch_audit after
    insert or update or delete on halodb.trend_batch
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
            if nvl(:old.report_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.report_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_DATE',
                    p_page_id          => 261,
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

            if nvl(:old.org_name,
                   '-1') <> nvl(:new.org_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORG_NAME',
                    p_page_id          => 261,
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
                    p_page_id          => 261,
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
                    p_page_id          => 261,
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
                    p_page_id          => 261,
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

            if nvl(:old.report_type,
                   '-1') <> nvl(:new.report_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_TYPE',
                    p_page_id          => 261,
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

            if nvl(:old.adverse_event_from_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.adverse_event_from_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_FROM_DATE',
                    p_page_id          => 261,
                    p_value            => :new.adverse_event_from_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.adverse_event_from_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.adverse_event_to_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.adverse_event_to_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_TO_DATE',
                    p_page_id          => 261,
                    p_value            => :new.adverse_event_to_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.adverse_event_to_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.adverse_event_from_date_format,
                   '-1') <> nvl(:new.adverse_event_from_date_format,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_FROM_DATE_FORMAT',
                    p_page_id          => 261,
                    p_value            => :new.adverse_event_from_date_format,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.adverse_event_from_date_format,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.adverse_event_to_date_format,
                   '-1') <> nvl(:new.adverse_event_to_date_format,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_TO_DATE_FORMAT',
                    p_page_id          => 261,
                    p_value            => :new.adverse_event_to_date_format,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.adverse_event_to_date_format,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.nca_report_num,
                   '-1') <> nvl(:new.nca_report_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NCA_REPORT_NUM',
                    p_page_id          => 261,
                    p_value            => :new.nca_report_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nca_report_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mfr_ref_num,
                   '-1') <> nvl(:new.mfr_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MFR_REF_NUM',
                    p_page_id          => 261,
                    p_value            => :new.mfr_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mfr_ref_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.nomenclature_code,
                   '-1') <> nvl(:new.nomenclature_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_CODE',
                    p_page_id          => 261,
                    p_value            => :new.nomenclature_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nomenclature_code,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
                    p_page_id          => 261,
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

            if nvl(:old.imdrf_code_choice1,
                   '-1') <> nvl(:new.imdrf_code_choice1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CODE_CHOICE1',
                    p_page_id          => 261,
                    p_value            => :new.imdrf_code_choice1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_code_choice1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.imdrf_clinical_code_choice1,
                   '-1') <> nvl(:new.imdrf_clinical_code_choice1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CLINICAL_CODE_CHOICE1',
                    p_page_id          => 261,
                    p_value            => :new.imdrf_clinical_code_choice1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_clinical_code_choice1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.imdrf_health_code_choice1,
                   '-1') <> nvl(:new.imdrf_health_code_choice1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_HEALTH_CODE_CHOICE1',
                    p_page_id          => 261,
                    p_value            => :new.imdrf_health_code_choice1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_health_code_choice1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.trend_based_upon_code,
                   '-1') <> nvl(:new.trend_based_upon_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREND_BASED_UPON_CODE',
                    p_page_id          => 261,
                    p_value            => :new.trend_based_upon_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trend_based_upon_code,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.trend_based_upon_other,
                   '-1') <> nvl(:new.trend_based_upon_other,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREND_BASED_UPON_OTHER',
                    p_page_id          => 261,
                    p_value            => :new.trend_based_upon_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trend_based_upon_other,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.trend_info,
                   '-1') <> nvl(:new.trend_info,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREND_INFO',
                    p_page_id          => 261,
                    p_value            => :new.trend_info,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trend_info,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.trend_est_trigger_level,
                   '-1') <> nvl(:new.trend_est_trigger_level,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREND_EST_TRIGGER_LEVEL',
                    p_page_id          => 261,
                    p_value            => :new.trend_est_trigger_level,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_health_code_choice1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.trend_identified_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.trend_identified_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'TREND_IDENTIFIED_DATE',
                    p_page_id          => 261,
                    p_value            => :new.trend_identified_date,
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

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.report_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_DATE',
                    p_page_id          => 261,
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

            if :old.org_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORG_NAME',
                    p_page_id          => 261,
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
                    p_page_id          => 261,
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
                    p_page_id          => 261,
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
                    p_page_id          => 261,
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

            if :old.report_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_TYPE',
                    p_page_id          => 261,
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

            if :old.adverse_event_from_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_FROM_DATE',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.adverse_event_from_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.adverse_event_to_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_TO_DATE',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.adverse_event_to_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.adverse_event_from_date_format is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_FROM_DATE_FORMAT',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.adverse_event_from_date_format,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.adverse_event_to_date_format is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_TO_DATE_FORMAT',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.adverse_event_to_date_format,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.nca_report_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'NCA_REPORT_NUM',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nca_report_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mfr_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'MFR_REF_NUM',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mfr_ref_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.nomenclature_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_CODE',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nomenclature_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
                    p_page_id          => 261,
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

            if :old.imdrf_code_choice1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CODE_CHOICE1',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_code_choice1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.imdrf_clinical_code_choice1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CLINICAL_CODE_CHOICE1',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_clinical_code_choice1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.imdrf_health_code_choice1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_HEALTH_CODE_CHOICE1',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_health_code_choice1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.trend_based_upon_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREND_BASED_UPON_CODE',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trend_based_upon_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.trend_based_upon_other is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREND_BASED_UPON_OTHER',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trend_based_upon_other,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.trend_info is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREND_INFO',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trend_info,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.trend_est_trigger_level is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREND_EST_TRIGGER_LEVEL',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trend_est_trigger_level,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.trend_identified_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREND_IDENTIFIED_DATE',
                    p_page_id          => 261,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trend_identified_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_trend_batch_audit enable;

