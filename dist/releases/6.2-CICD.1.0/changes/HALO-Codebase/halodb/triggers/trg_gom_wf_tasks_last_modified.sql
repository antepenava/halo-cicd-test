-- liquibase formatted sql
-- changeset HALODB:1764329828361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_tasks_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_tasks_last_modified.sql:null:f7525180713888a888169608cb13b9cedd51c76c:create

create or replace editionable trigger halodb.trg_gom_wf_tasks_last_modified before
    insert or update on halodb.gom_wf_tasks
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_tasks_last_modified enable;

