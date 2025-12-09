-- liquibase formatted sql
-- changeset HALODB:1764329857714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_sae_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_sae_audit.sql:null:28e106c308690150d0a1b9b67f1030a9ad4a07b5:create

create or replace editionable trigger halodb.trg_mir_sae_audit after
    insert or update or delete on halodb.mir_sae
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
            if nvl(:old.status,
                   '-1') <> nvl(:new.status,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STATUS',
                    p_page_id          => 241,
                    p_value            => :new.status,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.status,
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

            if nvl(:old.subject_id,
                   '-1') <> nvl(:new.subject_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUBJECT_ID',
                    p_page_id          => 241,
                    p_value            => :new.subject_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.subject_id,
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

            if nvl(:old.country_code,
                   '-1') <> nvl(:new.country_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_CODE',
                    p_page_id          => 241,
                    p_value            => :new.country_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.country_code,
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

            if nvl(:old.sae_dd,
                   '-1') <> nvl(:new.sae_dd,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SAE_DD',
                    p_page_id          => 241,
                    p_value            => :new.sae_dd,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sae_dd,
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

            if nvl(:old.event_classification,
                   '-1') <> nvl(:new.event_classification,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_CLASSIFICATION',
                    p_page_id          => 241,
                    p_value            => :new.event_classification,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_classification,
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

            if nvl(:old.procedure_sponsor_assessment,
                   '-1') <> nvl(:new.procedure_sponsor_assessment,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PROCEDURE_SPONSOR_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => :new.procedure_sponsor_assessment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.procedure_sponsor_assessment,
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

            if nvl(:old.procedure_inv_assessment,
                   '-1') <> nvl(:new.procedure_inv_assessment,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PROCEDURE_INV_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => :new.procedure_inv_assessment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.procedure_inv_assessment,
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

            if nvl(:old.device_sponsor_assessment,
                   '-1') <> nvl(:new.device_sponsor_assessment,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_SPONSOR_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => :new.device_sponsor_assessment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_sponsor_assessment,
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

            if nvl(:old.device_inv_assessment,
                   '-1') <> nvl(:new.device_inv_assessment,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_INV_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => :new.device_inv_assessment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_inv_assessment,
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

            if nvl(:old.unanticipated_sade,
                   '-1') <> nvl(:new.unanticipated_sade,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UNANTICIPATED_SADE',
                    p_page_id          => 241,
                    p_value            => :new.unanticipated_sade,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unanticipated_sade,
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

            if nvl(:old.investigation_arm,
                   '-1') <> nvl(:new.investigation_arm,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INVESTIGATION_ARM',
                    p_page_id          => 241,
                    p_value            => :new.investigation_arm,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.investigation_arm,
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

            if nvl(:old.event_status,
                   '-1') <> nvl(:new.event_status,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_STATUS',
                    p_page_id          => 241,
                    p_value            => :new.event_status,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_status,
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

            if nvl(:old.event_resolution_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.event_resolution_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_RESOLUTION_DATE',
                    p_page_id          => 241,
                    p_value            => :new.event_resolution_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_resolution_date,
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

            if nvl(:old.sae_id_code,
                   '-1') <> nvl(:new.sae_id_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SAE_ID_CODE',
                    p_page_id          => 241,
                    p_value            => :new.sae_id_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sae_id_code,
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

            if nvl(:old.patient_onset_age,
                   '-1') <> nvl(:new.patient_onset_age,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ONSET_AGE',
                    p_page_id          => 241,
                    p_value            => :new.patient_onset_age,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_onset_age,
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

            if nvl(:old.sae_batch_id,
                   '-1') <> nvl(:new.sae_batch_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SAE_BATCH_ID',
                    p_page_id          => 241,
                    p_value            => :new.sae_batch_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sae_batch_id,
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
            if :old.status is not null then
                halo.get_audit_values(
                    p_source_name      => 'STATUS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.status,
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

            if :old.subject_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUBJECT_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.subject_id,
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

            if :old.country_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_CODE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.country_code,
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

            if :old.sae_dd is not null then
                halo.get_audit_values(
                    p_source_name      => 'SAE_DD',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sae_dd,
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

            if :old.event_classification is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_CLASSIFICATION',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_classification,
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

            if :old.procedure_sponsor_assessment is not null then
                halo.get_audit_values(
                    p_source_name      => 'PROCEDURE_SPONSOR_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.procedure_sponsor_assessment,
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

            if :old.procedure_inv_assessment is not null then
                halo.get_audit_values(
                    p_source_name      => 'PROCEDURE_INV_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.procedure_inv_assessment,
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

            if :old.device_sponsor_assessment is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_SPONSOR_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_sponsor_assessment,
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

            if :old.device_inv_assessment is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_INV_ASSESSMENT',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_inv_assessment,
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

            if :old.unanticipated_sade is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNANTICIPATED_SADE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unanticipated_sade,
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

            if :old.investigation_arm is not null then
                halo.get_audit_values(
                    p_source_name      => 'INVESTIGATION_ARM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.investigation_arm,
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

            if :old.event_status is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_STATUS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_status,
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

            if :old.event_resolution_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_RESOLUTION_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_resolution_date,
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

            if :old.sae_id_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SAE_ID_CODE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sae_id_code,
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

            if :old.patient_onset_age is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ONSET_AGE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_onset_age,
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

            if :old.sae_batch_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'SAE_BATCH_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sae_batch_id,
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

alter trigger halodb.trg_mir_sae_audit enable;

