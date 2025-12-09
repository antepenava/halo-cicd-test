-- liquibase formatted sql
-- changeset HALODB:1764329848501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_inv_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_inv_last_modified.sql:null:79990dd103f43ceeda39598e39ddf5a75684548d:create

create or replace editionable trigger halodb.trg_mir_mfr_inv_last_modified before
    insert or update on halodb.mir_mfr_investigation
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_inv_last_modified enable;

