-- liquibase formatted sql
-- changeset HALODB:1764329814891 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_rmm_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_rmm_last_modified.sql:null:a102f31285da46421536d854bd6e6aaffa8013a9:create

create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_last_modified before
    insert or update on halodb.gom_rmd_x_rmm
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_last_modified enable;

