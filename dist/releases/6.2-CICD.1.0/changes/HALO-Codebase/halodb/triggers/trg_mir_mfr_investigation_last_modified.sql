-- liquibase formatted sql
-- changeset HALODB:1764329849037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_investigation_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_investigation_last_modified.sql:null:49f0fb772db97e663eb046463b22365f7e92d41c:create

create or replace editionable trigger halodb.trg_mir_mfr_investigation_last_modified before
    insert or update on halodb.mir_mfr_investigation
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_investigation_last_modified enable;

