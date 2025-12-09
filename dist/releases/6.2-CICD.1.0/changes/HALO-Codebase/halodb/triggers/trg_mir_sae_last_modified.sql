-- liquibase formatted sql
-- changeset HALODB:1764329857900 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_sae_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_sae_last_modified.sql:null:ea7da7601f9c7fa472502d463bac16cac19f7384:create

create or replace editionable trigger halodb.trg_mir_sae_last_modified before
    insert or update on halodb.mir_sae
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_sae_last_modified enable;

