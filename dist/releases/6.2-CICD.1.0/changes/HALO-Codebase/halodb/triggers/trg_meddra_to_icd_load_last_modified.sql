-- liquibase formatted sql
-- changeset HALODB:1764329832917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_to_icd_load_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_to_icd_load_last_modified.sql:null:9ffa67ac63506dc41abb1acef90d7e6090c38b07:create

create or replace editionable trigger halodb.trg_meddra_to_icd_load_last_modified before
    insert or update on halodb.meddra_to_icd_load
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_to_icd_load_last_modified enable;

