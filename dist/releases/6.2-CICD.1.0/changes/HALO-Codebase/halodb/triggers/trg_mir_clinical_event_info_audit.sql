-- liquibase formatted sql
-- changeset HALODB:1764329834890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_clinical_event_info_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_clinical_event_info_audit.sql:null:30f9a4b61549830a1df1db05d9c4fd0ee71c0038:create

create or replace editionable trigger halodb.trg_mir_clinical_event_info_audit after
    insert or update or delete on halodb.mir_clinical_event_info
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
            if nvl(:old.imdrf_code_missing,
                   '-1') <> nvl(:new.imdrf_code_missing,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CODE_MISSING',
                    p_page_id          => 244,
                    p_value            => :new.imdrf_code_missing,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_code_missing,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.num_patients_involved,
                   '-1') <> nvl(:new.num_patients_involved,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NUM_PATIENTS_INVOLVED',
                    p_page_id          => 244,
                    p_value            => :new.num_patients_involved,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.num_patients_involved,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.current_dev_loc,
                   '-1') <> nvl(:new.current_dev_loc,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CURRENT_DEV_LOC',
                    p_page_id          => 244,
                    p_value            => :new.current_dev_loc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.current_dev_loc,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.current_dev_loc_other_text,
                   '-1') <> nvl(:new.current_dev_loc_other_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CURRENT_DEV_LOC_OTHER_TEXT',
                    p_page_id          => 244,
                    p_value            => :new.current_dev_loc_other_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.current_dev_loc_other_text,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_operator_at_event,
                   '-1') <> nvl(:new.dev_operator_at_event,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_OPERATOR_AT_EVENT',
                    p_page_id          => 244,
                    p_value            => :new.dev_operator_at_event,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_operator_at_event,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_operator_at_event_other,
                   '-1') <> nvl(:new.dev_operator_at_event_other,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_OPERATOR_AT_EVENT_OTHER',
                    p_page_id          => 244,
                    p_value            => :new.dev_operator_at_event_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_operator_at_event_other,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_usage,
                   '-1') <> nvl(:new.dev_usage,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_USAGE',
                    p_page_id          => 244,
                    p_value            => :new.dev_usage,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_usage,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.dev_usage_other,
                   '-1') <> nvl(:new.dev_usage_other,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_USAGE_OTHER',
                    p_page_id          => 244,
                    p_value            => :new.dev_usage_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_usage_other,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;
            --if nvl(:OLD.PATIENT_REMEDIAL_ACTION, '-1') <> nvl(:NEW.PATIENT_REMEDIAL_ACTION, '-1') then HALO.GET_AUDIT_VALUES(p_source_name => 'PATIENT_REMEDIAL_ACTION', p_page_id => 244, p_value => :NEW.PATIENT_REMEDIAL_ACTION, p_decode_value => decode_value, p_label => decode_label, p_value_old => :OLD.PATIENT_REMEDIAL_ACTION, p_interactive_grid => 0, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , decode_value, :NEW.master_id, record_version, decode_value_old); end if;
            if nvl(:old.corona_confirmed_flag,
                   '-1') <> nvl(:new.corona_confirmed_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CORONA_CONFIRMED_FLAG',
                    p_page_id          => 244,
                    p_value            => :new.corona_confirmed_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.corona_confirmed_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.devices_involved,
                   '-1') <> nvl(:new.devices_involved,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICES_INVOLVED',
                    p_page_id          => 244,
                    p_value            => :new.devices_involved,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.devices_involved,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mfr_contacted_flag,
                   '-1') <> nvl(:new.mfr_contacted_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MFR_CONTACTED_FLAG',
                    p_page_id          => 244,
                    p_value            => :new.mfr_contacted_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mfr_contacted_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.covid_test_confirmed_flag,
                   '-1') <> nvl(:new.covid_test_confirmed_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COVID_TEST_CONFIRMED_FLAG',
                    p_page_id          => 244,
                    p_value            => :new.covid_test_confirmed_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.covid_test_confirmed_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.covid_test_details,
                   '-1') <> nvl(:new.covid_test_details,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COVID_TEST_DETAILS',
                    p_page_id          => 244,
                    p_value            => :new.covid_test_details,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.covid_test_details,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.injury_status,
                   '-1') <> nvl(:new.injury_status,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INJURY_STATUS',
                    p_page_id          => 244,
                    p_value            => :new.injury_status,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.injury_status,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mp_supplier,
                   '-1') <> nvl(:new.mp_supplier,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MP_SUPPLIER',
                    p_page_id          => 244,
                    p_value            => :new.mp_supplier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mp_supplier,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.summary_flag,
                   '-1') <> nvl(:new.summary_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUMMARY_FLAG',
                    p_page_id          => 244,
                    p_value            => :new.summary_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.summary_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.summary_count,
                   '-1') <> nvl(:new.summary_count,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUMMARY_COUNT',
                    p_page_id          => 244,
                    p_value            => :new.summary_count,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.summary_count,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.event_procedure_type,
                   '-1') <> nvl(:new.event_procedure_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_PROCEDURE_TYPE',
                    p_page_id          => 244,
                    p_value            => :new.event_procedure_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_procedure_type,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.imdrf_code_missing is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CODE_MISSING',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_code_missing,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.num_patients_involved is not null then
                halo.get_audit_values(
                    p_source_name      => 'NUM_PATIENTS_INVOLVED',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.num_patients_involved,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.current_dev_loc is not null then
                halo.get_audit_values(
                    p_source_name      => 'CURRENT_DEV_LOC',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.current_dev_loc,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.current_dev_loc_other_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'CURRENT_DEV_LOC_OTHER_TEXT',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.current_dev_loc_other_text,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_operator_at_event is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_OPERATOR_AT_EVENT',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_operator_at_event,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_operator_at_event_other is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_OPERATOR_AT_EVENT_OTHER',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_operator_at_event_other,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_usage is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_USAGE',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_usage,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.dev_usage_other is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_USAGE_OTHER',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_usage_other,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;
            --IF :OLD.PATIENT_REMEDIAL_ACTION is not null then HALO.GET_AUDIT_VALUES(p_source_name => 'PATIENT_REMEDIAL_ACTION', p_page_id => 244, p_value => null, p_decode_value => decode_value, p_label => decode_label, p_interactive_grid => 0, p_value_old => :OLD.PATIENT_REMEDIAL_ACTION, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , '[Deleted]', :OLD.master_id, record_version, decode_value_old); end if;
            if :old.corona_confirmed_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'CORONA_CONFIRMED_FLAG',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.corona_confirmed_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.devices_involved is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICES_INVOLVED',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.devices_involved,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mfr_contacted_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'MFR_CONTACTED_FLAG',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mfr_contacted_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.covid_test_confirmed_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'COVID_TEST_CONFIRMED_FLAG',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.covid_test_confirmed_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.covid_test_details is not null then
                halo.get_audit_values(
                    p_source_name      => 'COVID_TEST_DETAILS',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.covid_test_details,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.injury_status is not null then
                halo.get_audit_values(
                    p_source_name      => 'INJURY_STATUS',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.injury_status,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mp_supplier is not null then
                halo.get_audit_values(
                    p_source_name      => 'MP_SUPPLIER',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mp_supplier,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.summary_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUMMARY_FLAG',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.summary_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.summary_count is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUMMARY_COUNT',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.summary_count,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.event_procedure_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_PROCEDURE_TYPE',
                    p_page_id          => 244,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_procedure_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_mir_clinical_event_info_audit enable;

