-- liquibase formatted sql
-- changeset HALODB:1764329833090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_x_collection_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_x_collection_last_modified.sql:null:3d254ee56edc87b345e31174c9e692bc02e4b8fd:create

create or replace editionable trigger halodb.trg_meddra_x_collection_last_modified before
    insert or update on halodb.meddra_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_x_collection_last_modified enable;

