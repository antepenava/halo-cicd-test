-- liquibase formatted sql
-- changeset HALODB:1764329860673 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_trend_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_trend_last_modified.sql:null:b016851403bdc86e6b5dc3a24b544ce183ad94e8:create

create or replace editionable trigger halodb.trg_mir_trend_last_modified before
    insert or update on halodb.mir_trend
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_trend_last_modified enable;

