-- liquibase formatted sql
-- changeset HALODB:1764329828443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_tasks_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_tasks_update_special.sql:null:b4c5789e6c9c367852472b16dd62e335180300af:create

create or replace editionable trigger halodb.trg_gom_wf_tasks_update_special before
    insert or update on halodb.gom_wf_tasks
    for each row
begin
    :new.wf_task_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_wf_tasks_update_special enable;

