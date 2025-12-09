-- liquibase formatted sql
-- changeset HALODB:1764329804238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_update.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_update.sql:null:d79aa1841e4dd3dcc276b4c24e20dbd106ba9e58:create

create or replace editionable trigger halodb.trg_gom_lv_update before
    insert or update on halodb.gom_lv
    for each row
begin
    :new.lv_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_lv_update enable;

