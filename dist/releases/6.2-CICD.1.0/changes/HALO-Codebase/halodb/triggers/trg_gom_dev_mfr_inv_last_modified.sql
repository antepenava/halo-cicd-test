-- liquibase formatted sql
-- changeset HALODB:1764329745204 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_mfr_inv_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_mfr_inv_last_modified.sql:null:ee5b9649677958c6c73d9ffd082de2846292874f:create

create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_last_modified before
    insert or update on halodb.gom_dev_mfr_inv
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_mfr_inv_last_modified enable;

