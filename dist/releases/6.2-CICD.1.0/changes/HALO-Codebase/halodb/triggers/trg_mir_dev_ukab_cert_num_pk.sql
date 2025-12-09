-- liquibase formatted sql
-- changeset HALODB:1764329837316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_ukab_cert_num_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_ukab_cert_num_pk.sql:null:270967c607caea9d133d6ab22b6b3bef354608c4:create

create or replace editionable trigger halodb.trg_mir_dev_ukab_cert_num_pk before
    insert on halodb.mir_dev_ukab_cert_num
    for each row
begin
    if :new.mir_dev_ukab_cert_num_id is null then
        :new.mir_dev_ukab_cert_num_id := halo.seq_mir_dev_ukab_cert_num_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mir_dev_ukab_cert_num_pk enable;

