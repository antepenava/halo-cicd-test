-- liquibase formatted sql
-- changeset HALODB:1764329741513 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_task_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_task_last_modified.sql:null:f41cc5445a44d0dab1b3552fc9d6e690c43b467b:create

create or replace editionable trigger halodb.trg_gom_capa_x_task_last_modified before
    insert or update on halodb.gom_capa_x_task
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_capa_x_task_last_modified enable;

