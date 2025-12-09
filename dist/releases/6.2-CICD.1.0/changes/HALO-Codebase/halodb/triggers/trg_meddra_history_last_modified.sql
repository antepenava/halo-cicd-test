-- liquibase formatted sql
-- changeset HALODB:1764329829509 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_history_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_history_last_modified.sql:null:ebdcd3526b3c46eeb0c541394bac3d64e24a3b53:create

create or replace editionable trigger halodb.trg_meddra_history_last_modified before
    insert or update on halodb.meddra_history
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_history_last_modified enable;

