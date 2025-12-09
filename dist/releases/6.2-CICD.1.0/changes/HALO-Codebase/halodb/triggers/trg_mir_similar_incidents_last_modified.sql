-- liquibase formatted sql
-- changeset HALODB:1764329859276 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_similar_incidents_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_similar_incidents_last_modified.sql:null:1e28731017c3a9e5b27a7f5899fb30e8d86b2b2c:create

create or replace editionable trigger halodb.trg_mir_similar_incidents_last_modified before
    insert or update on halodb.mir_similar_incidents
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_similar_incidents_last_modified enable;

