-- liquibase formatted sql
-- changeset HALODB:1764329741336 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_task_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_task_audit.sql:null:2ee59f568c70430cec4706f3ec227f500b6a75ac:create

create or replace editionable trigger halodb.trg_gom_capa_x_task_audit after
    insert or update or delete on halodb.gom_capa_x_task
    for each row
declare
    record_version  number;
    linked_record   varchar(255);
    l_revision_only number;
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.cxt_capaid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        begin
            select
                wf_task_name
            into linked_record
            from
                gom_wf_tasks
            where
                wf_task_id = :new.cxt_taskid;

        exception
            when no_data_found then
                linked_record := 'Task name not found in lookup!';
        end;

        record_version := halo.gom_current_record_version(:new.cxt_capaid);
        if nvl(:old.cxt_capaid,
               '-1') <> :new.cxt_capaid then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'CAPA Task',
                linked_record || ' [LOOKUP]',
                :new.cxt_capaid,
                record_version
            );
        end if;

    elsif deleting then
        begin
            select
                wf_task_name
            into linked_record
            from
                gom_wf_tasks
            where
                wf_task_id = :old.cxt_taskid;

        exception
            when no_data_found then
                linked_record := 'Task name not found in lookup!';
        end;

        record_version := halo.gom_current_record_version(:old.cxt_capaid);
        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'CAPA Task',
            linked_record || ' [LOOKUP] [DELETED]',
            :old.cxt_capaid,
            record_version
        );

    end if;

end;
/

alter trigger halodb.trg_gom_capa_x_task_audit enable;

