-- liquibase formatted sql
-- changeset HALODB:1764329846063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_fsca_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_fsca_last_modified.sql:null:d15c3653f66c7038545e05befa1edd33d8ae3b9a:create

create or replace editionable trigger halodb.trg_mir_fsca_last_modified before
    insert or update on halodb.mir_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_fsca_last_modified enable;

