-- liquibase formatted sql
-- changeset HALODB:1764329880474 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_sae_batch_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_sae_batch_last_modified.sql:null:0592545be0e4e21f469f1b9b5dbfaca10a6bc1e9:create

create or replace editionable trigger halodb.trg_sae_batch_last_modified before
    insert or update on halodb.sae_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_sae_batch_last_modified enable;

