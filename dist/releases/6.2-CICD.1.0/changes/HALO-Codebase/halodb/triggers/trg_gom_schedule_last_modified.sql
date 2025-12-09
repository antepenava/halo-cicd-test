-- liquibase formatted sql
-- changeset HALODB:1764329819284 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_last_modified.sql:null:07023d7b76d86c8d983629f0dec69493db32b8b9:create

create or replace editionable trigger halodb.trg_gom_schedule_last_modified before
    insert or update on halodb.gom_schedule
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_schedule_last_modified enable;

