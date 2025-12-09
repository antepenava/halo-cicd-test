-- liquibase formatted sql
-- changeset HALODB:1764329859909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_similar_incidents_period_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_similar_incidents_period_audit.sql:null:7e3fa16ba684bc43a786eab3930d5eacbc083d8e:create

create or replace editionable trigger halodb.trg_mir_similar_incidents_period_audit after
    insert or update or delete on halodb.mir_similar_incidents_period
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
            if nvl(:old.start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'START_DATE',
                    p_page_id          => 247,
                    p_value            => :new.start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.start_date,
                    p_interactive_grid => 1,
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

            if nvl(:old.end_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.end_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'END_DATE',
                    p_page_id          => 247,
                    p_value            => :new.end_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.end_date,
                    p_interactive_grid => 1,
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

            if nvl(:old.country_sim_inc,
                   '-1') <> nvl(:new.country_sim_inc,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_SIM_INC',
                    p_page_id          => 247,
                    p_value            => :new.country_sim_inc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.country_sim_inc,
                    p_interactive_grid => 1,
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

            if nvl(:old.eea_ch_tr_sim_inc,
                   '-1') <> nvl(:new.eea_ch_tr_sim_inc,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EEA_CH_TR_SIM_INC',
                    p_page_id          => 247,
                    p_value            => :new.eea_ch_tr_sim_inc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.eea_ch_tr_sim_inc,
                    p_interactive_grid => 1,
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

            if nvl(:old.world_sim_inc,
                   '-1') <> nvl(:new.world_sim_inc,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'WORLD_SIM_INC',
                    p_page_id          => 247,
                    p_value            => :new.world_sim_inc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.world_sim_inc,
                    p_interactive_grid => 1,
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

            if nvl(:old.country_sim_dev,
                   '-1') <> nvl(:new.country_sim_dev,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_SIM_DEV',
                    p_page_id          => 247,
                    p_value            => :new.country_sim_dev,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.country_sim_dev,
                    p_interactive_grid => 1,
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

            if nvl(:old.eea_ch_tr_sim_dev,
                   '-1') <> nvl(:new.eea_ch_tr_sim_dev,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EEA_CH_TR_SIM_DEV',
                    p_page_id          => 247,
                    p_value            => :new.eea_ch_tr_sim_dev,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.eea_ch_tr_sim_dev,
                    p_interactive_grid => 1,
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

            if nvl(:old.world_sim_dev,
                   '-1') <> nvl(:new.world_sim_dev,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'WORLD_SIM_DEV',
                    p_page_id          => 247,
                    p_value            => :new.world_sim_dev,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.world_sim_dev,
                    p_interactive_grid => 1,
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

            if nvl(:old.mir_similar_incidents_period_type_id,
                   '-1') <> nvl(:new.mir_similar_incidents_period_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_SIMILAR_INCIDENTS_PERIOD_TYPE_ID',
                    p_page_id          => 247,
                    p_value            => :new.mir_similar_incidents_period_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_similar_incidents_period_type_id,
                    p_interactive_grid => 1,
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
            if :old.start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'START_DATE',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.start_date,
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

            if :old.end_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'END_DATE',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.end_date,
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

            if :old.country_sim_inc is not null then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_SIM_INC',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.country_sim_inc,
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

            if :old.eea_ch_tr_sim_inc is not null then
                halo.get_audit_values(
                    p_source_name      => 'EEA_CH_TR_SIM_INC',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.eea_ch_tr_sim_inc,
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

            if :old.world_sim_inc is not null then
                halo.get_audit_values(
                    p_source_name      => 'WORLD_SIM_INC',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.world_sim_inc,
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

            if :old.country_sim_dev is not null then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_SIM_DEV',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.country_sim_dev,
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

            if :old.eea_ch_tr_sim_dev is not null then
                halo.get_audit_values(
                    p_source_name      => 'EEA_CH_TR_SIM_DEV',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.eea_ch_tr_sim_dev,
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

            if :old.world_sim_dev is not null then
                halo.get_audit_values(
                    p_source_name      => 'WORLD_SIM_DEV',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.world_sim_dev,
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

            if :old.mir_similar_incidents_period_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_SIMILAR_INCIDENTS_PERIOD_TYPE_ID',
                    p_page_id          => 247,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_similar_incidents_period_type_id,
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

alter trigger halodb.trg_mir_similar_incidents_period_audit enable;

