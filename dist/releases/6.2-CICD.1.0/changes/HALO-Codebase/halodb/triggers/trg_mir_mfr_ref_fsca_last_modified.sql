-- liquibase formatted sql
-- changeset HALODB:1764329849441 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_ref_fsca_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_ref_fsca_last_modified.sql:null:993de8ca7491b52f9b92ad2c432ab05dafe91cf8:create

create or replace editionable trigger halodb.trg_mir_mfr_ref_fsca_last_modified before
    insert or update on halodb.mir_mfr_ref_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_ref_fsca_last_modified enable;

