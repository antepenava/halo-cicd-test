-- liquibase formatted sql
-- changeset HALODB:1764329745696 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_nb_num_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_nb_num_last_modified.sql:null:721e6703c1f17c90efc5ae3af7203b41b97efdb1:create

create or replace editionable trigger halodb.trg_gom_dev_nb_num_last_modified before
    insert or update on halodb.gom_dev_nb_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_nb_num_last_modified enable;

