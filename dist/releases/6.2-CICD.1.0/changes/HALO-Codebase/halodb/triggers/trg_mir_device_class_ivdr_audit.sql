-- liquibase formatted sql
-- changeset HALODB:1764329838208 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_class_ivdr_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_class_ivdr_audit.sql:null:8ce51d8e751b4adc16ae59881b5ab0ff009e7a0a:create

create or replace editionable trigger halodb.trg_mir_device_class_ivdr_audit after
    insert or update or delete on halodb.mir_device_class_ivdr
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
            if nvl(:old.self_testing_flag,
                   '-1') <> nvl(:new.self_testing_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SELF_TESTING_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.self_testing_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.self_testing_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.near_patient_testing_flag,
                   '-1') <> nvl(:new.near_patient_testing_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NEAR_PATIENT_TESTING_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.near_patient_testing_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.near_patient_testing_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.professional_testing_flag,
                   '-1') <> nvl(:new.professional_testing_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PROFESSIONAL_TESTING_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.professional_testing_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.professional_testing_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.companion_diagnostics_flag,
                   '-1') <> nvl(:new.companion_diagnostics_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COMPANION_DIAGNOSTICS_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.companion_diagnostics_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.companion_diagnostics_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reagent_flag,
                   '-1') <> nvl(:new.reagent_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REAGENT_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.reagent_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reagent_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.software_flag,
                   '-1') <> nvl(:new.software_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SOFTWARE_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.software_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.software_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.instrument_flag,
                   '-1') <> nvl(:new.instrument_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INSTRUMENT_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.instrument_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.instrument_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.sterile_conditions_flag,
                   '-1') <> nvl(:new.sterile_conditions_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STERILE_CONDITIONS_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.sterile_conditions_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sterile_conditions_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.self_testing_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SELF_TESTING_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.self_testing_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.near_patient_testing_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'NEAR_PATIENT_TESTING_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.near_patient_testing_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.professional_testing_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'PROFESSIONAL_TESTING_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.professional_testing_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.companion_diagnostics_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'COMPANION_DIAGNOSTICS_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.companion_diagnostics_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reagent_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'REAGENT_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reagent_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.software_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SOFTWARE_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.software_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.instrument_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'INSTRUMENT_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.instrument_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.sterile_conditions_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'STERILE_CONDITIONS_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sterile_conditions_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_mir_device_class_ivdr_audit enable;

