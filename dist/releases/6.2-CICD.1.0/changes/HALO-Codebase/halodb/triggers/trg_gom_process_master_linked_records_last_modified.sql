-- liquibase formatted sql
-- changeset HALODB:1764329810703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_linked_records_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_linked_records_last_modified.sql:null:3d1bf1b8dc544419131974a26ff573a21645aa52:create

create or replace editionable trigger halodb.trg_gom_process_master_linked_records_last_modified before
    insert or update on halodb.gom_process_master_linked_records
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_linked_records_last_modified enable;

