-- liquibase formatted sql
-- changeset HALODB:1764329839125 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_class_mdr_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_class_mdr_audit.sql:null:428def8e68b6d4c6b1d54c8b76569c354546d93c:create

create or replace editionable trigger halodb.trg_mir_device_class_mdr_audit after
    insert or update or delete on halodb.mir_device_class_mdr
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
            if nvl(:old.implantable_flag,
                   '-1') <> nvl(:new.implantable_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTABLE_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.implantable_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implantable_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.active_device_flag,
                   '-1') <> nvl(:new.active_device_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ACTIVE_DEVICE_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.active_device_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.active_device_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.intended_to_admin_flag,
                   '-1') <> nvl(:new.intended_to_admin_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INTENDED_TO_ADMIN_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.intended_to_admin_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.intended_to_admin_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

            if nvl(:old.measuring_function_flag,
                   '-1') <> nvl(:new.measuring_function_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MEASURING_FUNCTION_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.measuring_function_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.measuring_function_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reusable_flag,
                   '-1') <> nvl(:new.reusable_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REUSABLE_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.reusable_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reusable_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

            if nvl(:old.systems_flag,
                   '-1') <> nvl(:new.systems_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SYSTEMS_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.systems_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.systems_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.procedure_packs_flag,
                   '-1') <> nvl(:new.procedure_packs_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PROCEDURE_PACKS_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.procedure_packs_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.procedure_packs_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.custom_made_flag,
                   '-1') <> nvl(:new.custom_made_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CUSTOM_MADE_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.custom_made_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.custom_made_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.non_medical_flag,
                   '-1') <> nvl(:new.non_medical_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NON_MEDICAL_FLAG',
                    p_page_id          => 242,
                    p_value            => :new.non_medical_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.non_medical_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.implantable_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTABLE_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implantable_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.active_device_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ACTIVE_DEVICE_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.active_device_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.intended_to_admin_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'INTENDED_TO_ADMIN_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.intended_to_admin_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

            if :old.measuring_function_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'MEASURING_FUNCTION_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.measuring_function_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reusable_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'REUSABLE_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reusable_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

            if :old.systems_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SYSTEMS_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.systems_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.procedure_packs_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'PROCEDURE_PACKS_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.procedure_packs_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.custom_made_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'CUSTOM_MADE_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.custom_made_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.non_medical_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'NON_MEDICAL_FLAG',
                    p_page_id          => 242,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.non_medical_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_mir_device_class_mdr_audit enable;

