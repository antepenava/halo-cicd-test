-- liquibase formatted sql
-- changeset HALODB:1764329835460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_clinical_event_info_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_clinical_event_info_last_modified.sql:null:70f1a81ebd88936ad3b5ceed01c3bc368259ec51:create

create or replace editionable trigger halodb.trg_mir_clinical_event_info_last_modified before
    insert or update on halodb.mir_clinical_event_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_clinical_event_info_last_modified enable;

