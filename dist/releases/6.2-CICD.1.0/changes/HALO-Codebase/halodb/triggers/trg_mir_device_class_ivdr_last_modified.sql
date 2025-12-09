-- liquibase formatted sql
-- changeset HALODB:1764329838377 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_class_ivdr_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_class_ivdr_last_modified.sql:null:53486a0c9ad562d2acfca6a6da3fe20dec986715:create

create or replace editionable trigger halodb.trg_mir_device_class_ivdr_last_modified before
    insert or update on halodb.mir_device_class_ivdr
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_class_ivdr_last_modified enable;

