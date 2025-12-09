-- liquibase formatted sql
-- changeset HALODB:1764329860090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_similar_incidents_period_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_similar_incidents_period_last_modified.sql:null:2410bfa806bcb5e1a967969a08a832edc173320a:create

create or replace editionable trigger halodb.trg_mir_similar_incidents_period_last_modified before
    insert or update on halodb.mir_similar_incidents_period
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_similar_incidents_period_last_modified enable;

