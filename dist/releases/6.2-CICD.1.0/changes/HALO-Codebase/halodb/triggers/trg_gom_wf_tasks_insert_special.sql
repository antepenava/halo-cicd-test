-- liquibase formatted sql
-- changeset HALODB:1764329828276 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_tasks_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_tasks_insert_special.sql:null:8780270863c0721a071b3fabb64ce5d7ecc04663:create

create or replace editionable trigger halodb.trg_gom_wf_tasks_insert_special before
    insert on halodb.gom_wf_tasks
    for each row
begin
    :new.wf_task_createtime := current_date;
    :new.wf_task_lastchanged := current_date;
    :new.wf_task_disabled := nvl(:new.wf_task_disabled,
                                 0);
end;
/

alter trigger halodb.trg_gom_wf_tasks_insert_special enable;

