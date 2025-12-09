-- liquibase formatted sql
-- changeset HALODB:1764329844187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_distrib_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_distrib_last_modified.sql:null:b6a2fa4e85a6c9d2c0e17b572691cdbeea4f3748:create

create or replace editionable trigger halodb.trg_mir_device_info_distrib_last_modified before
    insert or update on halodb.mir_device_info_distrib
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_info_distrib_last_modified enable;

