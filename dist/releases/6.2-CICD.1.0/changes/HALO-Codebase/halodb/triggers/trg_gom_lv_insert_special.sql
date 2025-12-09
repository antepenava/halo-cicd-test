-- liquibase formatted sql
-- changeset HALODB:1764329803453 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_insert_special.sql:null:977acaf051170ccfb8a53e6b4fb5740e214756ec:create

create or replace editionable trigger halodb.trg_gom_lv_insert_special before
    insert on halodb.gom_lv
    for each row
begin
    :new.lv_createtime := current_date;
    :new.lv_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_lv_insert_special enable;

