-- liquibase formatted sql
-- changeset HALODB:1764329818858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_audit.sql:null:4ac7d9af53cdf9e4a9acd4f14e025df0f9b415d7:create

create or replace editionable trigger halodb.trg_gom_schedule_audit after
    insert or update or delete on halodb.gom_schedule
    for each row
declare
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number := -22222; -- Hardcoded code for scheduler records
    record_version   number := null;
begin
    if inserting
    or updating then
        if nvl(:old.schedule_new_records,
               '-1') <> nvl(:new.schedule_new_records,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_NEW_RECORDS',
                p_page_id          => 93,
                p_value            => :new.schedule_new_records,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_new_records,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_id,
               '-1') <> nvl(:new.schedule_id,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_ID',
                p_page_id          => 93,
                p_value            => :new.schedule_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_id,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_start_date,
               to_date('1900-01-01',
               'yyyy-mm-dd')) <> nvl(:new.schedule_start_date,
                                     to_date('1900-01-01',
                                     'yyyy-mm-dd')) then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_START_DATE',
                p_page_id          => 93,
                p_value            => :new.schedule_start_date,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_start_date,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.record_content_clear,
               '-1') <> nvl(:new.record_content_clear,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_RECORD_CONTENT_CLEAR',
                p_page_id          => 93,
                p_value            => :new.record_content_clear,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.record_content_clear,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.record_update_period,
               '-1') <> nvl(:new.record_update_period,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_RECORD_UPDATE_PERIOD',
                p_page_id          => 93,
                p_value            => :new.record_update_period,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.record_update_period,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_child_records,
               '-1') <> nvl(:new.schedule_child_records,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_CHILD_RECORDS',
                p_page_id          => 93,
                p_value            => :new.schedule_child_records,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_child_records,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_name,
               '-1') <> nvl(:new.schedule_name,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_NAME',
                p_page_id          => 93,
                p_value            => :new.schedule_name,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_name,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_daily,
               '-1') <> nvl(:new.schedule_daily,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_DAILY',
                p_page_id          => 93,
                p_value            => :new.schedule_daily,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_daily,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_periodicity,
               '-1') <> nvl(:new.schedule_periodicity,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_PERIODICITY',
                p_page_id          => 93,
                p_value            => :new.schedule_periodicity,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_periodicity,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_process_record_id,
               '-1') <> nvl(:new.schedule_process_record_id,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_PROCESS_RECORD_ID',
                p_page_id          => 93,
                p_value            => :new.schedule_process_record_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_process_record_id,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_parent_id,
               '-1') <> nvl(:new.schedule_parent_id,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_PARENT_ID',
                p_page_id          => 93,
                p_value            => :new.schedule_parent_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_parent_id,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_monthly_select,
               '-1') <> nvl(:new.schedule_monthly_select,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_MONTHLY_SELECT',
                p_page_id          => 93,
                p_value            => :new.schedule_monthly_select,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_monthly_select,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_end_date,
               to_date('1900-01-01',
               'yyyy-mm-dd')) <> nvl(:new.schedule_end_date,
                                     to_date('1900-01-01',
                                     'yyyy-mm-dd')) then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_END_DATE',
                p_page_id          => 93,
                p_value            => :new.schedule_end_date,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_end_date,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_core_process,
               '-1') <> nvl(:new.schedule_core_process,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_CORE_PROCESS',
                p_page_id          => 93,
                p_value            => :new.schedule_core_process,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_core_process,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_yearly,
               '-1') <> nvl(:new.schedule_yearly,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_YEARLY',
                p_page_id          => 93,
                p_value            => :new.schedule_yearly,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_yearly,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_final_days,
               '-1') <> nvl(:new.schedule_final_days,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_FINAL_DAYS',
                p_page_id          => 93,
                p_value            => :new.schedule_final_days,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_final_days,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_wf_id,
               '-1') <> nvl(:new.schedule_wf_id,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_WF_ID',
                p_page_id          => 93,
                p_value            => :new.schedule_wf_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_wf_id,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_monthly,
               '-1') <> nvl(:new.schedule_monthly,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_MONTHLY',
                p_page_id          => 93,
                p_value            => :new.schedule_monthly,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_monthly,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_wf_task_id,
               '-1') <> nvl(:new.schedule_wf_task_id,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_WF_TASK_ID',
                p_page_id          => 93,
                p_value            => :new.schedule_wf_task_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_wf_task_id,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_orgentity,
               '-1') <> nvl(:new.schedule_orgentity,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_ORGENTITY_ID',
                p_page_id          => 93,
                p_value            => :new.schedule_orgentity,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_orgentity,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_repeat,
               '-1') <> nvl(:new.schedule_repeat,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_REPEAT',
                p_page_id          => 93,
                p_value            => :new.schedule_repeat,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_repeat,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.schedule_territory,
               '-1') <> nvl(:new.schedule_territory,
                            '-1') then
            halo.get_audit_values(
                p_item_name        => 'P93_SCHEDULE_TERRITORY',
                p_page_id          => 93,
                p_value            => :new.schedule_territory,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 0,
                p_value_old        => :old.schedule_territory,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                decode_value,
                v_master_id,
                record_version,
                decode_value_old
            );

        end if;

    elsif deleting then
        if :new.schedule_id is not null then
            halo.get_audit_label(
                p_source_name      => 'SCHEDULE_ID',
                p_page_id          => 93,
                p_label            => decode_label,
                p_interactive_grid => 0
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                decode_label,
                '[Deleted]',
                v_master_id,
                record_version,
                :old.schedule_id
            );

        end if;
    end if;
end;
/

alter trigger halodb.trg_gom_schedule_audit enable;

