-- liquibase formatted sql
-- changeset HALODB:1764329806576 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentities_update.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentities_update.sql:null:e239550ba1e3530c4b038d95593eafe44323815b:create

create or replace editionable trigger halodb.trg_gom_orgentities_update before
    insert or update on halodb.gom_orgentities
    for each row
begin
    :new.orgentities_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_orgentities_update enable;

