-- liquibase formatted sql
-- changeset HALODB:1764329826536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_insert_special.sql:null:cc4f2d8a8d6434d7f577ae1246704ffe483c4f52:create

create or replace editionable trigger halodb.trg_gom_wf_insert_special before
    insert on halodb.gom_wf
    for each row
begin
    :new.wf_createtime := current_date;
end;
/

alter trigger halodb.trg_gom_wf_insert_special enable;

