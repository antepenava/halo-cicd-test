-- liquibase formatted sql
-- changeset HALODB:1764329737150 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_x_collection_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_x_collection_last_modified.sql:null:86bc5b831a4acb7f42c22f1ad11aa43a90ab3c40:create

create or replace editionable trigger halodb.trg_gmdn_x_collection_last_modified before
    insert or update on halodb.gmdn_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_x_collection_last_modified enable;

