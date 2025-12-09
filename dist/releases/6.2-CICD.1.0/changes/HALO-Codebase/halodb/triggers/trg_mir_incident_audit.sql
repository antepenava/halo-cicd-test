-- liquibase formatted sql
-- changeset HALODB:1764329846882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_incident_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_incident_audit.sql:null:cee6553982ef14cedfa9424b6f4581abaa8fd4ae:create

create or replace editionable trigger halodb.trg_mir_incident_audit after
    insert or update or delete on halodb.mir_incident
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
            if nvl(:old.mir_admin_info_id,
                   '-1') <> nvl(:new.mir_admin_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_ADMIN_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_admin_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_admin_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_device_info_id,
                   '-1') <> nvl(:new.mir_device_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_device_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_device_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_mfr_investigation_id,
                   '-1') <> nvl(:new.mir_mfr_investigation_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INVESTIGATION_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_mfr_investigation_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_mfr_investigation_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_patient_info_id,
                   '-1') <> nvl(:new.mir_patient_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PATIENT_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_patient_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_patient_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_clinical_event_info_id,
                   '-1') <> nvl(:new.mir_clinical_event_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CLINICAL_EVENT_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_clinical_event_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_clinical_event_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_initial_reporter_info_id,
                   '-1') <> nvl(:new.mir_initial_reporter_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_INITIAL_REPORTER_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_initial_reporter_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_initial_reporter_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_fsca_id,
                   '-1') <> nvl(:new.mir_fsca_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_FSCA_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_fsca_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_fsca_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_trend_id,
                   '-1') <> nvl(:new.mir_trend_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TREND_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_trend_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_trend_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.version,
                   '-1') <> nvl(:new.version,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'VERSION',
                    p_page_id          => 241,
                    p_value            => :new.version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.version,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.creation_date,
                   '-1') <> nvl(:new.creation_date,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CREATION_DATE',
                    p_page_id          => 241,
                    p_value            => :new.creation_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.creation_date,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.form_language,
                   '-1') <> nvl(:new.form_language,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FORM_LANGUAGE',
                    p_page_id          => 241,
                    p_value            => :new.form_language,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.form_language,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_psr_id,
                   '-1') <> nvl(:new.mir_psr_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PSR_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_psr_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_psr_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.mir_admin_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_ADMIN_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_admin_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_device_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_device_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_mfr_investigation_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INVESTIGATION_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_mfr_investigation_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_patient_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PATIENT_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_patient_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_clinical_event_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CLINICAL_EVENT_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_clinical_event_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_initial_reporter_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_INITIAL_REPORTER_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_initial_reporter_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_fsca_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_FSCA_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_fsca_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_trend_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_TREND_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_trend_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.version is not null then
                halo.get_audit_values(
                    p_source_name      => 'VERSION',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.version,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.creation_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'CREATION_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.creation_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.form_language is not null then
                halo.get_audit_values(
                    p_source_name      => 'FORM_LANGUAGE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.form_language,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_psr_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_PSR_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_psr_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_mir_incident_audit enable;

