-- liquibase formatted sql
-- changeset HALODB:1764329851274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_patient_info_code_choice_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_patient_info_code_choice_last_modified.sql:null:e1671e42abbc6c45e67e6a9eb90e0e3aa98674f8:create

create or replace editionable trigger halodb.trg_mir_patient_info_code_choice_last_modified before
    insert or update on halodb.mir_patient_info_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_patient_info_code_choice_last_modified enable;

