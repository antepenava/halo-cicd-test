-- liquibase formatted sql
-- changeset HALODB:1764329810958 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_special.sql:null:1a359cd1d78db76698cbc10447c7c3c761cdd4d1:create

create or replace editionable trigger halodb.trg_gom_process_master_special before
    insert on halodb.gom_process_master
    for each row
begin
    :new.master_createtime := current_timestamp;
    :new.master_created_by := current_timestamp;
    :new.master_deactivated := 0;
end;
/

alter trigger halodb.trg_gom_process_master_special enable;

