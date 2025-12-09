-- liquibase formatted sql
-- changeset HALODB:1764329829152 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_full_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_full_last_modified.sql:null:4290c16598f1ae3d8db08174fcb43ac1822c6dba:create

create or replace editionable trigger halodb.trg_meddra_full_last_modified before
    insert or update on halodb.meddra_full
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_full_last_modified enable;

