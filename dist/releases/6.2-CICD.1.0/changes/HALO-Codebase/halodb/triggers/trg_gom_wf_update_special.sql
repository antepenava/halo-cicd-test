-- liquibase formatted sql
-- changeset HALODB:1764329828520 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_update_special.sql:null:0711f4347358ac2d4963324cef9a8ab8035c5b99:create

create or replace editionable trigger halodb.trg_gom_wf_update_special before
    insert or update on halodb.gom_wf
    for each row
begin
    :new.wf_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_wf_update_special enable;

