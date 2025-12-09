-- liquibase formatted sql
-- changeset HALODB:1764329831128 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_release_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_release_last_modified.sql:null:7d0734840c27e538c75e4c361617317e564ba272:create

create or replace editionable trigger halodb.trg_meddra_release_last_modified before
    insert or update on halodb.meddra_release
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_release_last_modified enable;

