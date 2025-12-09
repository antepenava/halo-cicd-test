-- liquibase formatted sql
-- changeset HALODB:1764329811194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_update.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_update.sql:null:25b5f00a653f124aec0f6412a20ad89f8791b43f:create

create or replace editionable trigger halodb.trg_gom_process_master_update before
    insert or update on halodb.gom_process_master
    for each row
begin
    :new.master_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_update enable;

