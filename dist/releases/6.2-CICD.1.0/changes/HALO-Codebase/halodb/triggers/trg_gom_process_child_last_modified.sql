-- liquibase formatted sql
-- changeset HALODB:1764329808468 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_child_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_child_last_modified.sql:null:2e1e40b81b3d21057df31af10b26e18da5ea0aff:create

create or replace editionable trigger halodb.trg_gom_process_child_last_modified before
    insert or update on halodb.gom_process_child
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_child_last_modified enable;

