-- liquibase formatted sql
-- changeset HALODB:1764329804172 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_metadata_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_metadata_last_modified.sql:null:5a2832f988ca5e523e32f8c3d70a085500a39f05:create

create or replace editionable trigger halodb.trg_gom_lv_metadata_last_modified before
    insert or update on halodb.gom_lv_metadata
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_lv_metadata_last_modified enable;

