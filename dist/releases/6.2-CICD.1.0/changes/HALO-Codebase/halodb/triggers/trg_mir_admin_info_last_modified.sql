-- liquibase formatted sql
-- changeset HALODB:1764329834164 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_admin_info_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_admin_info_last_modified.sql:null:4680b3c9e3d2373c3ba8ec8b6cc1ce908cb08923:create

create or replace editionable trigger halodb.trg_mir_admin_info_last_modified before
    insert or update on halodb.mir_admin_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_admin_info_last_modified enable;

