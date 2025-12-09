-- liquibase formatted sql
-- changeset HALODB:1764329809935 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_insert_special.sql:null:52e46fc32a3854c6f8bfc90d06b09d995646cbad:create

create or replace editionable trigger halodb.trg_gom_process_master_insert_special before
    insert on halodb.gom_process_master
    for each row
begin
    :new.master_createtime := current_date;
    :new.master_deactivated := 0;
    :new.master_created_by := v('APP_USER');
end;
/

alter trigger halodb.trg_gom_process_master_insert_special enable;

