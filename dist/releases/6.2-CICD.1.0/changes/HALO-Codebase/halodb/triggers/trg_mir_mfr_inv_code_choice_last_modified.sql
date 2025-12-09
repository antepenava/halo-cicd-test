-- liquibase formatted sql
-- changeset HALODB:1764329848368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_inv_code_choice_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_inv_code_choice_last_modified.sql:null:2e758c196d75aeebf46536dcf4f775820f90f4c3:create

create or replace editionable trigger halodb.trg_mir_mfr_inv_code_choice_last_modified before
    insert or update on halodb.mir_mfr_inv_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_inv_code_choice_last_modified enable;

