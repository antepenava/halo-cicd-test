-- liquibase formatted sql
-- changeset HALODB:1764329837714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_ukab_id_num_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_ukab_id_num_pk.sql:null:20ba0d973af5284bdc8ecd102f7e3d6114508bb8:create

create or replace editionable trigger halodb.trg_mir_dev_ukab_id_num_pk before
    insert on halodb.mir_dev_ukab_id_num
    for each row
begin
    if :new.mir_dev_ukab_id_num_id is null then
        :new.mir_dev_ukab_id_num_id := halo.seq_mir_dev_ukab_id_num_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mir_dev_ukab_id_num_pk enable;

