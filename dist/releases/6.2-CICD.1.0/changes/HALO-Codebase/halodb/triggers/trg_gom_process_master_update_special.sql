-- liquibase formatted sql
-- changeset HALODB:1764329811282 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_update_special.sql:null:33d79fc7c16025cc13cf79caba9c8cb355e469a8:create

create or replace editionable trigger halodb.trg_gom_process_master_update_special before
    insert or update on halodb.gom_process_master
    for each row
begin
    :new.master_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_update_special enable;

