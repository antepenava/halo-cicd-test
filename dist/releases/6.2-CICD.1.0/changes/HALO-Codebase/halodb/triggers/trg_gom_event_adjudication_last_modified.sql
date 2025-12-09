-- liquibase formatted sql
-- changeset HALODB:1764329801570 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_event_adjudication_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_event_adjudication_last_modified.sql:null:b73b06214316e5c4cdd8e88cf892ed49c71bdd97:create

create or replace editionable trigger halodb.trg_gom_event_adjudication_last_modified before
    insert or update on halodb.gom_event_adjudication
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_event_adjudication_last_modified enable;

