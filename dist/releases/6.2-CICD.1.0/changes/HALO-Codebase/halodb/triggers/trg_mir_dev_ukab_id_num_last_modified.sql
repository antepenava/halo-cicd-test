-- liquibase formatted sql
-- changeset HALODB:1764329837639 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_ukab_id_num_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_ukab_id_num_last_modified.sql:null:acbbd1ca1f866a4e9027dee5468526ade831122a:create

create or replace editionable trigger halodb.trg_mir_dev_ukab_id_num_last_modified before
    insert or update on halodb.mir_dev_ukab_id_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_ukab_id_num_last_modified enable;

