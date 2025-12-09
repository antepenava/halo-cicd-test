-- liquibase formatted sql
-- changeset HALODB:1764329851441 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_patient_info_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_patient_info_last_modified.sql:null:d800ce6743cbba2ef7cc6b92a12388d46bd1cf35:create

create or replace editionable trigger halodb.trg_mir_patient_info_last_modified before
    insert or update on halodb.mir_patient_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_patient_info_last_modified enable;

