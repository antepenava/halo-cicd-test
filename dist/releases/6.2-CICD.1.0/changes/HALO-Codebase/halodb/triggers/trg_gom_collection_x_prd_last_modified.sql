-- liquibase formatted sql
-- changeset HALODB:1764329743048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_collection_x_prd_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_collection_x_prd_last_modified.sql:null:a4b519c8e2205b08d2be1aa63e9bbe58261bb389:create

create or replace editionable trigger halodb.trg_gom_collection_x_prd_last_modified before
    insert or update on halodb.gom_collection_x_prd
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_collection_x_prd_last_modified enable;

