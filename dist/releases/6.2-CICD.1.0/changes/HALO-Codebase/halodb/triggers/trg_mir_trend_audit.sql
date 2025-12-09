-- liquibase formatted sql
-- changeset HALODB:1764329860502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_trend_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_trend_audit.sql:null:feb44651178139c1f37949e3151c4c3cde77f449:create

create or replace editionable trigger halodb.trg_mir_trend_audit after
    insert or update or delete on halodb.mir_trend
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
            if nvl(:old.identified_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.identified_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'IDENTIFIED_DATE',
                    p_page_id          => 241,
                    p_value            => :new.identified_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.identified_date,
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

            if nvl(:old.analysis_time_period,
                   '-1') <> nvl(:new.analysis_time_period,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ANALYSIS_TIME_PERIOD',
                    p_page_id          => 241,
                    p_value            => :new.analysis_time_period,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.analysis_time_period,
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

            if nvl(:old.est_trigger_level,
                   '-1') <> nvl(:new.est_trigger_level,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EST_TRIGGER_LEVEL',
                    p_page_id          => 241,
                    p_value            => :new.est_trigger_level,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.est_trigger_level,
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

            if nvl(:old.subm_individually_flag,
                   '-1') <> nvl(:new.subm_individually_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUBM_INDIVIDUALLY_FLAG',
                    p_page_id          => 241,
                    p_value            => :new.subm_individually_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.subm_individually_flag,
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

            if nvl(:old.subm_to_ncas_details,
                   '-1') <> nvl(:new.subm_to_ncas_details,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SUBM_TO_NCAS_DETAILS',
                    p_page_id          => 241,
                    p_value            => :new.subm_to_ncas_details,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.subm_to_ncas_details,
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
            if :old.identified_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'IDENTIFIED_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.identified_date,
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

            if :old.analysis_time_period is not null then
                halo.get_audit_values(
                    p_source_name      => 'ANALYSIS_TIME_PERIOD',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.analysis_time_period,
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

            if :old.est_trigger_level is not null then
                halo.get_audit_values(
                    p_source_name      => 'EST_TRIGGER_LEVEL',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.est_trigger_level,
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

            if :old.subm_individually_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUBM_INDIVIDUALLY_FLAG',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.subm_individually_flag,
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

            if :old.subm_to_ncas_details is not null then
                halo.get_audit_values(
                    p_source_name      => 'SUBM_TO_NCAS_DETAILS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.subm_to_ncas_details,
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

alter trigger halodb.trg_mir_trend_audit enable;

