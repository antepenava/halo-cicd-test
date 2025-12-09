-- liquibase formatted sql
-- changeset HALODB:1764329809848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_insert.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_insert.sql:null:df1d377e79a151bde69c66a7fc12c6751c1b2465:create

create or replace editionable trigger halodb.trg_gom_process_master_insert before
    insert on halodb.gom_process_master
    for each row
begin
    :new.master_createtime := current_date;
    :new.master_deactivated := 0;
    :new.master_created_by := nvl(
        v('APP_USER'),
        'SYSTEM'
    );
end;
/

alter trigger halodb.trg_gom_process_master_insert enable;

