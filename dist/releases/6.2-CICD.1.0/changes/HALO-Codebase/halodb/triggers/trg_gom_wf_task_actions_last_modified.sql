-- liquibase formatted sql
-- changeset HALODB:1764329827165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_actions_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_actions_last_modified.sql:null:d5f3728244c7febb3f44bb33a8475dfeb689c20d:create

create or replace editionable trigger halodb.trg_gom_wf_task_actions_last_modified before
    insert or update on halodb.gom_wf_task_actions
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_task_actions_last_modified enable;

