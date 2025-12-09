-- liquibase formatted sql
-- changeset HALODB:1764329826676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_last_modified.sql:null:115580d49404734915d3f2e83fde2617bdee7185:create

create or replace editionable trigger halodb.trg_gom_wf_last_modified before
    insert or update on halodb.gom_wf
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_last_modified enable;

