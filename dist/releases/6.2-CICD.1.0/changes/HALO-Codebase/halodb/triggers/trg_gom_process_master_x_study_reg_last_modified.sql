-- liquibase formatted sql
-- changeset HALODB:1764329812286 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_study_reg_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_study_reg_last_modified.sql:null:5c85290ea6c240a7a0f563486203aefbad336a85:create

create or replace editionable trigger halodb.trg_gom_process_master_x_study_reg_last_modified before
    insert or update on halodb.gom_process_master_x_study_reg
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_study_reg_last_modified enable;

