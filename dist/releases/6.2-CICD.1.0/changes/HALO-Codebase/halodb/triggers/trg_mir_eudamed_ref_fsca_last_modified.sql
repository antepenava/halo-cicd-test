-- liquibase formatted sql
-- changeset HALODB:1764329845095 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_eudamed_ref_fsca_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_eudamed_ref_fsca_last_modified.sql:null:f359daa4ac4ea5029e3c3ecab46c9b8f7dd93705:create

create or replace editionable trigger halodb.trg_mir_eudamed_ref_fsca_last_modified before
    insert or update on halodb.mir_eudamed_ref_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_eudamed_ref_fsca_last_modified enable;

