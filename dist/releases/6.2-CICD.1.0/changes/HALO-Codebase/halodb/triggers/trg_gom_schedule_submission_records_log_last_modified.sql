-- liquibase formatted sql
-- changeset HALODB:1764329819433 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_submission_records_log_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_submission_records_log_last_modified.sql:null:024da8f7844605be8b765583c2289e1afa772eeb:create

create or replace editionable trigger halodb.trg_gom_schedule_submission_records_log_last_modified before
    insert or update on halodb.gom_schedule_submission_records_log
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_schedule_submission_records_log_last_modified enable;

