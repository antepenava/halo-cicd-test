-- liquibase formatted sql
-- changeset HALODB:1764329882881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_trend_batch_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_trend_batch_last_modified.sql:null:fe4c3a0bb03e48ddc77173bf66536838b1a82f4f:create

create or replace editionable trigger halodb.trg_trend_batch_last_modified before
    insert or update on halodb.trend_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_trend_batch_last_modified enable;

