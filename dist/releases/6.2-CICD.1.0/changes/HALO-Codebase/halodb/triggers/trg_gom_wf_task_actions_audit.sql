-- liquibase formatted sql
-- changeset HALODB:1764329826996 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_actions_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_actions_audit.sql:null:ee96714f28c638f7c8f8d8494f25a89382377b18:create

create or replace editionable trigger halodb.trg_gom_wf_task_actions_audit after
    insert or update or delete on halodb.gom_wf_task_actions
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
begin
    record_version := halo.gom_current_record_version(-33333) + 1;
    if ( inserting
    or updating ) then
        begin
            select
                action
            into decode_value
            from
                halo.view_task_actions
            where
                action_id = :new.wf_task_action_id;

        exception
            when others then
                decode_value := null;
        end;

        if nvl(:old.wf_task_action_id,
               '-1') <> nvl(:new.wf_task_action_id,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_ID ['
                || :new.wf_task_id
                || ']',
                decode_value,
                -33333,
                record_version
            );

        end if;

        if nvl(:old.wf_task_action_sortorder,
               '-1') <> nvl(:new.wf_task_action_sortorder,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_SORTORDER ['
                || :new.wf_task_id
                || ']',
                :new.wf_task_action_sortorder,
                -33333,
                record_version
            );
        end if;

        if nvl(:old.wf_task_action_type,
               '-1') <> nvl(:new.wf_task_action_type,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_TYPE ['
                || :new.wf_task_id
                || ']',
                :new.wf_task_action_type,
                -33333,
                record_version
            );
        end if;

        if nvl(:old.wf_task_action_repeat,
               '-1') <> nvl(:new.wf_task_action_repeat,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_REPEAT ['
                || :new.wf_task_id
                || ']',
                :new.wf_task_action_repeat,
                -33333,
                record_version
            );
        end if;

        if nvl(:old.wf_id,
               '-1') <> nvl(:new.wf_id,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_ID ['
                || :new.wf_task_id
                || ']',
                :new.wf_id,
                -33333,
                record_version
            );
        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(-33333) + 1;
        if :old.wf_task_action_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_ID ['
                || :old.wf_task_id
                || ']',
                '[Deleted]',
                -33333,
                record_version
            );

        end if;

        if :old.wf_task_action_sortorder is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_SORTORDER ['
                || :old.wf_task_id
                || ']',
                '[Deleted]',
                -33333,
                record_version
            );
        end if;

        if :old.wf_task_action_type is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_TYPE ['
                || :old.wf_task_id
                || ']',
                '[Deleted]',
                -33333,
                record_version
            );
        end if;

        if :old.wf_task_action_repeat is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_TASK_ACTION_REPEAT ['
                || :old.wf_task_id
                || ']',
                '[Deleted]',
                -33333,
                record_version
            );
        end if;

        if :old.wf_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'WF_ID ['
                || :old.wf_task_id
                || ']',
                '[Deleted]',
                -33333,
                record_version
            );
        end if;

    end if;

end;
/

alter trigger halodb.trg_gom_wf_task_actions_audit enable;

