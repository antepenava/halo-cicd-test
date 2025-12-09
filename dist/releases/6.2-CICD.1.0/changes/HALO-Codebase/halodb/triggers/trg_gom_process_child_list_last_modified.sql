-- liquibase formatted sql
-- changeset HALODB:1764329809207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_child_list_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_child_list_last_modified.sql:null:eabbc0a35da6ab3599a2ae024501ebcf85973db6:create

create or replace editionable trigger halodb.trg_gom_process_child_list_last_modified before
    insert or update on halodb.gom_process_child_list
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_child_list_last_modified enable;

