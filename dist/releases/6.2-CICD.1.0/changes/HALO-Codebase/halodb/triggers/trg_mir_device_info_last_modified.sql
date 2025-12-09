-- liquibase formatted sql
-- changeset HALODB:1764329844699 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_last_modified.sql:null:f1e23b94ee0975afaa5d2abaa42e47cc76fc8ad8:create

create or replace editionable trigger halodb.trg_mir_device_info_last_modified before
    insert or update on halodb.mir_device_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_info_last_modified enable;

