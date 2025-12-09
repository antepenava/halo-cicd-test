-- liquibase formatted sql
-- changeset HALODB:1764329827722 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_notifications_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_notifications_last_modified.sql:null:743d4161a365513b0ff7038d49119205ac9f6317:create

create or replace editionable trigger halodb.trg_gom_wf_task_notifications_last_modified before
    insert or update on halodb.gom_wf_task_notifications
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_task_notifications_last_modified enable;

