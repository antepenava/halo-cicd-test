-- liquibase formatted sql
-- changeset HALODB:1764329736297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_collection_x_collection_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_collection_x_collection_last_modified.sql:null:9332c1829c4762d4840177b8a88a269dc17c2be0:create

create or replace editionable trigger halodb.trg_gmdn_collection_x_collection_last_modified before
    insert or update on halodb.gmdn_collection_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_collection_x_collection_last_modified enable;

