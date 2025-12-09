-- liquibase formatted sql
-- changeset HALODB:1764329810020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_last_modified.sql:null:69e0c70ec5f7b28a53efb3be5109e58dfa99298c:create

create or replace editionable trigger halodb.trg_gom_process_master_last_modified before
    insert or update on halodb.gom_process_master
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_last_modified enable;

