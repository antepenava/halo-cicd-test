-- liquibase formatted sql
-- changeset HALODB:1764329827812 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_notifications_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_notifications_pk.sql:null:e98473e1852317c6a9dad61dd42787c41c33faeb:create

create or replace editionable trigger halodb.trg_gom_wf_task_notifications_pk before
    insert on halodb.gom_wf_task_notifications
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_wf_task_notifications_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_wf_task_notifications_pk enable;

