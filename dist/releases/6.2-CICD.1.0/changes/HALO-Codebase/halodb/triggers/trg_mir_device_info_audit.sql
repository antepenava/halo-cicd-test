-- liquibase formatted sql
-- changeset HALODB:1764329843543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_audit.sql:null:377cf1ac0a387c900b55e5fe55346aad83507739:create

create or replace editionable trigger halodb.trg_mir_device_info_audit after
    insert or update or delete on halodb.mir_device_info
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
            if nvl(:old.mir_device_class_ivdr_id,
                   '-1') <> nvl(:new.mir_device_class_ivdr_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_CLASS_IVDR_ID',
                    p_page_id          => 242,
                    p_value            => :new.mir_device_class_ivdr_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_device_class_ivdr_id,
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

            if nvl(:old.mir_device_class_mdr_id,
                   '-1') <> nvl(:new.mir_device_class_mdr_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_CLASS_MDR_ID',
                    p_page_id          => 242,
                    p_value            => :new.mir_device_class_mdr_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_device_class_mdr_id,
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

            if nvl(:old.udi_di,
                   '-1') <> nvl(:new.udi_di,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UDI_DI',
                    p_page_id          => 242,
                    p_value            => :new.udi_di,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.udi_di,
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

            if nvl(:old.udi_pi,
                   '-1') <> nvl(:new.udi_pi,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UDI_PI',
                    p_page_id          => 242,
                    p_value            => :new.udi_pi,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.udi_pi,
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

            if nvl(:old.udi_di_basic,
                   '-1') <> nvl(:new.udi_di_basic,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UDI_DI_BASIC',
                    p_page_id          => 242,
                    p_value            => :new.udi_di_basic,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.udi_di_basic,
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

            if nvl(:old.udi_di_unit_use,
                   '-1') <> nvl(:new.udi_di_unit_use,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UDI_DI_UNIT_USE',
                    p_page_id          => 242,
                    p_value            => :new.udi_di_unit_use,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.udi_di_unit_use,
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

            if nvl(:old.udi_issuing_entity,
                   -1) <> nvl(:new.udi_issuing_entity,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'UDI_ISSUING_ENTITY',
                    p_page_id          => 242,
                    p_value            => :new.udi_issuing_entity,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.udi_issuing_entity,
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

            if nvl(:old.nomenclature_system,
                   '-1') <> nvl(:new.nomenclature_system,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_SYSTEM',
                    p_page_id          => 242,
                    p_value            => :new.nomenclature_system,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nomenclature_system,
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

            if nvl(:old.nomenclature_system_other,
                   '-1') <> nvl(:new.nomenclature_system_other,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_SYSTEM_OTHER',
                    p_page_id          => 242,
                    p_value            => :new.nomenclature_system_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nomenclature_system_other,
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
                    p_page_id          => 242,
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

            if nvl(:old.trademark_name,
                   '-1') <> nvl(:new.trademark_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME',
                    p_page_id          => 242,
                    p_value            => :new.trademark_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trademark_name,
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

            if nvl(:old.dev_description,
                   '-1') <> nvl(:new.dev_description,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_DESCRIPTION',
                    p_page_id          => 242,
                    p_value            => :new.dev_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_description,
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
                    p_page_id          => 242,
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

            if nvl(:old.catalog_ref_num,
                   '-1') <> nvl(:new.catalog_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CATALOG_REF_NUM',
                    p_page_id          => 242,
                    p_value            => :new.catalog_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.catalog_ref_num,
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

            if nvl(:old.serial_num,
                   '-1') <> nvl(:new.serial_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SERIAL_NUM',
                    p_page_id          => 242,
                    p_value            => :new.serial_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.serial_num,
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

            if nvl(:old.lot_batch_num,
                   '-1') <> nvl(:new.lot_batch_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOT_BATCH_NUM',
                    p_page_id          => 242,
                    p_value            => :new.lot_batch_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.lot_batch_num,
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

            if nvl(:old.dev_software_ver,
                   '-1') <> nvl(:new.dev_software_ver,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_SOFTWARE_VER',
                    p_page_id          => 242,
                    p_value            => :new.dev_software_ver,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_software_ver,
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

            if nvl(:old.dev_firmware_ver,
                   '-1') <> nvl(:new.dev_firmware_ver,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FIRMWARE_VER',
                    p_page_id          => 242,
                    p_value            => :new.dev_firmware_ver,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_firmware_ver,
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

            if nvl(:old.dev_mfr_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.dev_mfr_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MFR_DATE',
                    p_page_id          => 242,
                    p_value            => :new.dev_mfr_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_mfr_date,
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

            if nvl(:old.dev_expiry_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.dev_expiry_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'DEV_EXPIRY_DATE',
                    p_page_id          => 242,
                    p_value            => :new.dev_expiry_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_expiry_date,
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

            if nvl(:old.implanted_date_from,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.implanted_date_from,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTED_DATE_FROM',
                    p_page_id          => 242,
                    p_value            => :new.implanted_date_from,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implanted_date_from,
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

            if nvl(:old.implanted_date_to,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.implanted_date_to,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTED_DATE_TO',
                    p_page_id          => 242,
                    p_value            => :new.implanted_date_to,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implanted_date_to,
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

            if nvl(:old.explanted_date_from,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.explanted_date_from,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANTED_DATE_FROM',
                    p_page_id          => 242,
                    p_value            => :new.explanted_date_from,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.explanted_date_from,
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

            if nvl(:old.explanted_date_to,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.explanted_date_to,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANTED_DATE_TO',
                    p_page_id          => 242,
                    p_value            => :new.explanted_date_to,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.explanted_date_to,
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

            if nvl(:old.implant_facility_name,
                   '-1') <> nvl(:new.implant_facility_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_FACILITY_NAME',
                    p_page_id          => 242,
                    p_value            => :new.implant_facility_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_facility_name,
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

            if nvl(:old.explant_facility_name,
                   '-1') <> nvl(:new.explant_facility_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANT_FACILITY_NAME',
                    p_page_id          => 242,
                    p_value            => :new.explant_facility_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.explant_facility_name,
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

            if nvl(:old.implant_duration_years,
                   '-1') <> nvl(:new.implant_duration_years,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_DURATION_YEARS',
                    p_page_id          => 242,
                    p_value            => :new.implant_duration_years,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_duration_years,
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

            if nvl(:old.implant_duration_days,
                   '-1') <> nvl(:new.implant_duration_days,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_DURATION_DAYS',
                    p_page_id          => 242,
                    p_value            => :new.implant_duration_days,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_duration_days,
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

            if nvl(:old.implant_duration_months,
                   '-1') <> nvl(:new.implant_duration_months,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_DURATION_MONTHS',
                    p_page_id          => 242,
                    p_value            => :new.implant_duration_months,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_duration_months,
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

            if nvl(:old.dev_market_date_year,
                   '-1') <> nvl(:new.dev_market_date_year,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MARKET_DATE_YEAR',
                    p_page_id          => 242,
                    p_value            => :new.dev_market_date_year,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_market_date_year,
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

            if nvl(:old.dev_market_date_month,
                   '-1') <> nvl(:new.dev_market_date_month,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MARKET_DATE_MONTH',
                    p_page_id          => 242,
                    p_value            => :new.dev_market_date_month,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_market_date_month,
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

            if nvl(:old.dev_market_date_type,
                   '-1') <> nvl(:new.dev_market_date_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MARKET_DATE_TYPE',
                    p_page_id          => 242,
                    p_value            => :new.dev_market_date_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_market_date_type,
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

            if nvl(:old.dev_class,
                   '-1') <> nvl(:new.dev_class,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS',
                    p_page_id          => 242,
                    p_value            => :new.dev_class,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_class,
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

            if nvl(:old.dev_class_mdd,
                   '-1') <> nvl(:new.dev_class_mdd,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_MDD',
                    p_page_id          => 242,
                    p_value            => :new.dev_class_mdd,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_class_mdd,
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

            if nvl(:old.dev_class_ivdd,
                   '-1') <> nvl(:new.dev_class_ivdd,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_IVDD',
                    p_page_id          => 242,
                    p_value            => :new.dev_class_ivdd,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_class_ivdd,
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

            if nvl(:old.dev_class_mdr,
                   '-1') <> nvl(:new.dev_class_mdr,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_MDR',
                    p_page_id          => 242,
                    p_value            => :new.dev_class_mdr,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_class_mdr,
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

            if nvl(:old.dev_class_ivdr,
                   '-1') <> nvl(:new.dev_class_ivdr,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_IVDR',
                    p_page_id          => 242,
                    p_value            => :new.dev_class_ivdr,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_class_ivdr,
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

            if nvl(:old.dev_accessories,
                   '-1') <> nvl(:new.dev_accessories,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_ACCESSORIES',
                    p_page_id          => 242,
                    p_value            => :new.dev_accessories,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_accessories,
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

            if nvl(:old.dev_associated,
                   '-1') <> nvl(:new.dev_associated,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_ASSOCIATED',
                    p_page_id          => 242,
                    p_value            => :new.dev_associated,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_associated,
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

            if nvl(:old.ce_mark,
                   '-1') <> nvl(:new.ce_mark,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CE_MARK',
                    p_page_id          => 242,
                    p_value            => :new.ce_mark,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ce_mark,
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

            if nvl(:old.certifying_auth,
                   '-1') <> nvl(:new.certifying_auth,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CERTIFYING_AUTH',
                    p_page_id          => 242,
                    p_value            => :new.certifying_auth,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.certifying_auth,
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

            if nvl(:old.certifying_auth_num,
                   '-1') <> nvl(:new.certifying_auth_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CERTIFYING_AUTH_NUM',
                    p_page_id          => 242,
                    p_value            => :new.certifying_auth_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.certifying_auth_num,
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

            if nvl(:old.defective_qty,
                   '-1') <> nvl(:new.defective_qty,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEFECTIVE_QTY',
                    p_page_id          => 242,
                    p_value            => :new.defective_qty,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.defective_qty,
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

            if nvl(:old.trademark_name_override,
                   '-1') <> nvl(:new.trademark_name_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => :new.trademark_name_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trademark_name_override,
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

            if nvl(:old.dev_description_override,
                   '-1') <> nvl(:new.dev_description_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_DESCRIPTION_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => :new.dev_description_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_description_override,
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

            if nvl(:old.model_num_override,
                   '-1') <> nvl(:new.model_num_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MODEL_NUM_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => :new.model_num_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.model_num_override,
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

            if nvl(:old.map_reported_device_id,
                   '-1') <> nvl(:new.map_reported_device_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MAP_REPORTED_DEVICE_ID',
                    p_page_id          => 242,
                    p_value            => :new.map_reported_device_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.map_reported_device_id,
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

            if nvl(:old.br_implant_surgeon,
                   '-1') <> nvl(:new.br_implant_surgeon,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BR_IMPLANT_SURGEON',
                    p_page_id          => 242,
                    p_value            => :new.br_implant_surgeon,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.br_implant_surgeon,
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

            if nvl(:old.br_explant_surgeon,
                   '-1') <> nvl(:new.br_explant_surgeon,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BR_EXPLANT_SURGEON',
                    p_page_id          => 242,
                    p_value            => :new.br_explant_surgeon,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.br_explant_surgeon,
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

            if nvl(:old.breast_ipi,
                   '-1') <> nvl(:new.breast_ipi,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BREAST_IPI',
                    p_page_id          => 242,
                    p_value            => :new.breast_ipi,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.breast_ipi,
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

            if nvl(:old.covid_related_flag,
                   '-1') <> nvl(:new.covid_related_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COVID_RELATED_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.covid_related_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.covid_related_flag,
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

            if nvl(:old.ivd_device_desc,
                   '-1') <> nvl(:new.ivd_device_desc,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IVD_DEVICE_DESC',
                    p_page_id          => 242,
                    p_value            => :new.ivd_device_desc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ivd_device_desc,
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

            if nvl(:old.product_name,
                   '-1') <> nvl(:new.product_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_NAME',
                    p_page_id          => 242,
                    p_value            => :new.product_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_name,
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

            if nvl(:old.devid_target_override,
                   '-1') <> nvl(:new.devid_target_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVID_TARGET_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => :new.devid_target_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.devid_target_override,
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

            if nvl(:old.implant_filler,
                   '-1') <> nvl(:new.implant_filler,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_FILLER',
                    p_page_id          => 242,
                    p_value            => :new.implant_filler,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_filler,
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

            if nvl(:old.implant_profile,
                   '-1') <> nvl(:new.implant_profile,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_PROFILE',
                    p_page_id          => 242,
                    p_value            => :new.implant_profile,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_profile,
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

            if nvl(:old.product_name_override,
                   '-1') <> nvl(:new.product_name_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_NAME_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => :new.product_name_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_name_override,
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

            if nvl(:old.nomenclature_code_text,
                   '-1') <> nvl(:new.nomenclature_code_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_CODE_TEXT',
                    p_page_id          => 242,
                    p_value            => :new.nomenclature_code_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nomenclature_code_text,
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

            if nvl(:old.nomenclature_ct,
                   '-1') <> nvl(:new.nomenclature_ct,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_CT',
                    p_page_id          => 242,
                    p_value            => :new.nomenclature_ct,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nomenclature_ct,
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

            if nvl(:old.device_last_maintained_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.device_last_maintained_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_LAST_MAINTAINED_DATE',
                    p_page_id          => 242,
                    p_value            => :new.device_last_maintained_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_last_maintained_date,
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

            if nvl(:old.explant_indication,
                   '-1') <> nvl(:new.explant_indication,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANT_INDICATION',
                    p_page_id          => 242,
                    p_value            => :new.explant_indication,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.explant_indication,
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

            if nvl(:old.implant_volume,
                   '-1') <> nvl(:new.implant_volume,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_VOLUME',
                    p_page_id          => 242,
                    p_value            => :new.implant_volume,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_volume,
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
            if :old.mir_device_class_ivdr_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_CLASS_IVDR_ID',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_device_class_ivdr_id,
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

            if :old.mir_device_class_mdr_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_CLASS_MDR_ID',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_device_class_mdr_id,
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

            if :old.udi_di is not null then
                halo.get_audit_values(
                    p_source_name      => 'UDI_DI',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.udi_di,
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

            if :old.udi_pi is not null then
                halo.get_audit_values(
                    p_source_name      => 'UDI_PI',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.udi_pi,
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

            if :old.udi_di_basic is not null then
                halo.get_audit_values(
                    p_source_name      => 'UDI_DI_BASIC',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.udi_di_basic,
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

            if :old.udi_di_unit_use is not null then
                halo.get_audit_values(
                    p_source_name      => 'UDI_DI_UNIT_USE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.udi_di_unit_use,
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

            if :old.udi_issuing_entity is not null then
                halo.get_audit_values(
                    p_source_name      => 'UDI_ISSUING_ENTITY',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.udi_issuing_entity,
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

            if :old.nomenclature_system is not null then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_SYSTEM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nomenclature_system,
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

            if :old.nomenclature_system_other is not null then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_SYSTEM_OTHER',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nomenclature_system_other,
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
                    p_page_id          => 242,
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

            if :old.trademark_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trademark_name,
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

            if :old.dev_description is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_DESCRIPTION',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_description,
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
                    p_page_id          => 242,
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

            if :old.catalog_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'CATALOG_REF_NUM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.catalog_ref_num,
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

            if :old.serial_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'SERIAL_NUM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.serial_num,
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

            if :old.lot_batch_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOT_BATCH_NUM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.lot_batch_num,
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

            if :old.dev_software_ver is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_SOFTWARE_VER',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_software_ver,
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

            if :old.dev_firmware_ver is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_FIRMWARE_VER',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_firmware_ver,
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

            if :old.dev_mfr_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MFR_DATE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_mfr_date,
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

            if :old.dev_expiry_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_EXPIRY_DATE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_expiry_date,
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

            if :old.implanted_date_from is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTED_DATE_FROM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implanted_date_from,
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

            if :old.implanted_date_to is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTED_DATE_TO',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implanted_date_to,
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

            if :old.explanted_date_from is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANTED_DATE_FROM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.explanted_date_from,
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

            if :old.explanted_date_to is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANTED_DATE_TO',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.explanted_date_to,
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

            if :old.implant_facility_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_FACILITY_NAME',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_facility_name,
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

            if :old.explant_facility_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANT_FACILITY_NAME',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.explant_facility_name,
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

            if :old.implant_duration_years is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_DURATION_YEARS',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_duration_years,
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

            if :old.implant_duration_days is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_DURATION_DAYS',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_duration_days,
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

            if :old.implant_duration_months is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_DURATION_MONTHS',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_duration_months,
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

            if :old.dev_market_date_year is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MARKET_DATE_YEAR',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_market_date_year,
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

            if :old.dev_market_date_month is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MARKET_DATE_MONTH',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_market_date_month,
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

            if :old.dev_market_date_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_MARKET_DATE_TYPE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_market_date_type,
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

            if :old.dev_class is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_class,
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

            if :old.dev_class_mdd is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_MDD',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_class_mdd,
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

            if :old.dev_class_ivdd is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_IVDD',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_class_ivdd,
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

            if :old.dev_class_mdr is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_MDR',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_class_mdr,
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

            if :old.dev_class_ivdr is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_CLASS_IVDR',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_class_ivdr,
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

            if :old.dev_accessories is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_ACCESSORIES',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_accessories,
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

            if :old.dev_associated is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_ASSOCIATED',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_associated,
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

            if :old.ce_mark is not null then
                halo.get_audit_values(
                    p_source_name      => 'CE_MARK',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ce_mark,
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

            if :old.certifying_auth is not null then
                halo.get_audit_values(
                    p_source_name      => 'CERTIFYING_AUTH',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.certifying_auth,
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

            if :old.certifying_auth_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'CERTIFYING_AUTH_NUM',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.certifying_auth_num,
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

            if :old.defective_qty is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEFECTIVE_QTY',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.defective_qty,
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

            if :old.trademark_name_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trademark_name_override,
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

            if :old.dev_description_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_DESCRIPTION_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_description_override,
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

            if :old.model_num_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'MODEL_NUM_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.model_num_override,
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

            if :old.map_reported_device_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MAP_REPORTED_DEVICE_ID',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.map_reported_device_id,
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

            if :old.br_implant_surgeon is not null then
                halo.get_audit_values(
                    p_source_name      => 'BR_IMPLANT_SURGEON',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.br_implant_surgeon,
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

            if :old.br_explant_surgeon is not null then
                halo.get_audit_values(
                    p_source_name      => 'BR_EXPLANT_SURGEON',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.br_explant_surgeon,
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

            if :old.breast_ipi is not null then
                halo.get_audit_values(
                    p_source_name      => 'BREAST_IPI',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.breast_ipi,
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

            if :old.covid_related_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'COVID_RELATED_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.covid_related_flag,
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

            if :old.ivd_device_desc is not null then
                halo.get_audit_values(
                    p_source_name      => 'IVD_DEVICE_DESC',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ivd_device_desc,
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

            if :old.product_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_NAME',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_name,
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

            if :old.devid_target_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVID_TARGET_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.devid_target_override,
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

            if :old.implant_filler is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_FILLER',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_filler,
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

            if :old.implant_profile is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_PROFILE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_profile,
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

            if :old.product_name_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_NAME_OVERRIDE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_name_override,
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

            if :old.nomenclature_code_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_CODE_TEXT',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nomenclature_code_text,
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

            if :old.nomenclature_ct is not null then
                halo.get_audit_values(
                    p_source_name      => 'NOMENCLATURE_CT',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nomenclature_ct,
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

            if :old.device_last_maintained_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_LAST_MAINTAINED_DATE',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_last_maintained_date,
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

            if :old.explant_indication is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXPLANT_INDICATION',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.explant_indication,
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

            if :old.implant_volume is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_VOLUME',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_volume,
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

alter trigger halodb.trg_mir_device_info_audit enable;

