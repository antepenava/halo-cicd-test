-- liquibase formatted sql
-- changeset HALODB:1764329836557 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_nb_cert_num_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_nb_cert_num_last_modified.sql:null:5b9e991cec360cc7b54bdd75d005cecc6b045326:create

create or replace editionable trigger halodb.trg_mir_dev_nb_cert_num_last_modified before
    insert or update on halodb.mir_dev_nb_cert_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_nb_cert_num_last_modified enable;

