-- liquibase formatted sql
-- changeset HALODB:1764329806511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentities_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentities_special.sql:null:716f9122730c9af438f9448e40fb0a707635f558:create

create or replace editionable trigger halodb.trg_gom_orgentities_special before
    insert on halodb.gom_orgentities
    for each row
begin
    :new.orgentities_createtime := current_date;
    :new.orgentities_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_orgentities_special enable;

