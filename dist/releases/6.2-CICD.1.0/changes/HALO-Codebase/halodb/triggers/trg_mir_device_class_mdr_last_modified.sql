-- liquibase formatted sql
-- changeset HALODB:1764329839313 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_class_mdr_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_class_mdr_last_modified.sql:null:239c92f8cce1898010aa270b467f7e1e48486a72:create

create or replace editionable trigger halodb.trg_mir_device_class_mdr_last_modified before
    insert or update on halodb.mir_device_class_mdr
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_class_mdr_last_modified enable;

