-- liquibase formatted sql
-- changeset HALODB:1764329745026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_mfr_inv_code_choice_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_mfr_inv_code_choice_last_modified.sql:null:70cafacf6f682a3f3da501cecf8c1c81af36b70b:create

create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_code_choice_last_modified before
    insert or update on halodb.gom_dev_mfr_inv_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_mfr_inv_code_choice_last_modified enable;

