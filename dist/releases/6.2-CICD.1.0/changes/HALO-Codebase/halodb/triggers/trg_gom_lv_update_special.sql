-- liquibase formatted sql
-- changeset HALODB:1764329804317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_update_special.sql:null:889882a67489bce829e73b0a07b67a49f312c1d2:create

create or replace editionable trigger halodb.trg_gom_lv_update_special before
    update on halodb.gom_lv
    for each row
begin
    :new.lv_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_lv_update_special enable;

