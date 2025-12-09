-- liquibase formatted sql
-- changeset HALODB:1764329827251 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_actions_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_actions_pk.sql:null:7135b06073b2ad5dfe22aac06525b38251f4c928:create

create or replace editionable trigger halodb.trg_gom_wf_task_actions_pk before
    insert on halodb.gom_wf_task_actions
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_wf_task_actions_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_wf_task_actions_pk enable;

