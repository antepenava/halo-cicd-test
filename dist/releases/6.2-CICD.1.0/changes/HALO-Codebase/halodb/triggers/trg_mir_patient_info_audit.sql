-- liquibase formatted sql
-- changeset HALODB:1764329850899 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_patient_info_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_patient_info_audit.sql:null:8c1c5237925b9950c2a0870f906a93eafeb0c3e3:create

create or replace editionable trigger halodb.trg_mir_patient_info_audit after
    insert or update or delete on halodb.mir_patient_info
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
            if nvl(:old.imdrf_missing_code_health_effect,
                   '-1') <> nvl(:new.imdrf_missing_code_health_effect,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_MISSING_CODE_HEALTH_EFFECT',
                    p_page_id          => 243,
                    p_value            => :new.imdrf_missing_code_health_effect,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_missing_code_health_effect,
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

            if nvl(:old.age_years,
                   '-1') <> nvl(:new.age_years,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGE_YEARS',
                    p_page_id          => 243,
                    p_value            => :new.age_years,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.age_years,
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

            if nvl(:old.age_months,
                   '-1') <> nvl(:new.age_months,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGE_MONTHS',
                    p_page_id          => 243,
                    p_value            => :new.age_months,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.age_months,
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

            if nvl(:old.age_days,
                   '-1') <> nvl(:new.age_days,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGE_DAYS',
                    p_page_id          => 243,
                    p_value            => :new.age_days,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.age_days,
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

            if nvl(:old.gender,
                   '-1') <> nvl(:new.gender,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GENDER',
                    p_page_id          => 243,
                    p_value            => :new.gender,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.gender,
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

            if nvl(:old.mass_kg,
                   '-1') <> nvl(:new.mass_kg,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MASS_KG',
                    p_page_id          => 243,
                    p_value            => :new.mass_kg,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mass_kg,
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

            if nvl(:old.breast_capsulectomy_flag,
                   '-1') <> nvl(:new.breast_capsulectomy_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BREAST_CAPSULECTOMY_FLAG',
                    p_page_id          => 243,
                    p_value            => :new.breast_capsulectomy_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.breast_capsulectomy_flag,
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

            if nvl(:old.implant_leftright,
                   '-1') <> nvl(:new.implant_leftright,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_LEFTRIGHT',
                    p_page_id          => 243,
                    p_value            => :new.implant_leftright,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implant_leftright,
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

            if nvl(:old.incision_site,
                   '-1') <> nvl(:new.incision_site,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INCISION_SITE',
                    p_page_id          => 243,
                    p_value            => :new.incision_site,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.incision_site,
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

            if nvl(:old.muscle_placement,
                   '-1') <> nvl(:new.muscle_placement,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MUSCLE_PLACEMENT',
                    p_page_id          => 243,
                    p_value            => :new.muscle_placement,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.muscle_placement,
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
            if :old.imdrf_missing_code_health_effect is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_MISSING_CODE_HEALTH_EFFECT',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_missing_code_health_effect,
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

            if :old.age_years is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGE_YEARS',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.age_years,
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

            if :old.age_months is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGE_MONTHS',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.age_months,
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

            if :old.age_days is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGE_DAYS',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.age_days,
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

            if :old.gender is not null then
                halo.get_audit_values(
                    p_source_name      => 'GENDER',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.gender,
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

            if :old.mass_kg is not null then
                halo.get_audit_values(
                    p_source_name      => 'MASS_KG',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mass_kg,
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

            if :old.breast_capsulectomy_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BREAST_CAPSULECTOMY_FLAG',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.breast_capsulectomy_flag,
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

            if :old.implant_leftright is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANT_LEFTRIGHT',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implant_leftright,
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

            if :old.incision_site is not null then
                halo.get_audit_values(
                    p_source_name      => 'INCISION_SITE',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.incision_site,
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

            if :old.muscle_placement is not null then
                halo.get_audit_values(
                    p_source_name      => 'MUSCLE_PLACEMENT',
                    p_page_id          => 243,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.muscle_placement,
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

alter trigger halodb.trg_mir_patient_info_audit enable;

