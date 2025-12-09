-- liquibase formatted sql
-- changeset HALODB:1764329835303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_clinical_event_info_code_choice_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_clinical_event_info_code_choice_last_modified.sql:null:edaf314c92fe3d2a73b7d9c89e8d57547a73132e:create

create or replace editionable trigger halodb.trg_mir_clinical_event_info_code_choice_last_modified before
    insert or update on halodb.mir_clinical_event_info_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_clinical_event_info_code_choice_last_modified enable;

