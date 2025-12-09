-- liquibase formatted sql
-- changeset HALODB:1764329849820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_ref_multi_dev_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_ref_multi_dev_last_modified.sql:null:cedb79cc503c45347463807dcee9a81095dab244:create

create or replace editionable trigger halodb.trg_mir_mfr_ref_multi_dev_last_modified before
    insert or update on halodb.mir_mfr_ref_multi_dev
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_ref_multi_dev_last_modified enable;

