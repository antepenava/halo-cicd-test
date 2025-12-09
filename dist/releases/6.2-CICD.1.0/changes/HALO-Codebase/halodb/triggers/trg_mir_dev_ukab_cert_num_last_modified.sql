-- liquibase formatted sql
-- changeset HALODB:1764329837244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_ukab_cert_num_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_ukab_cert_num_last_modified.sql:null:498921fe34b2b62274accdcfb46a33696f91445c:create

create or replace editionable trigger halodb.trg_mir_dev_ukab_cert_num_last_modified before
    insert or update on halodb.mir_dev_ukab_cert_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_ukab_cert_num_last_modified enable;

