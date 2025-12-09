-- liquibase formatted sql
-- changeset HALODB:1764329844621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_device_info_gmdn_cts_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_device_info_gmdn_cts_last_modified.sql:null:67a30484f96d5ea583938c4694e94dbcc5eb1524:create

create or replace editionable trigger halodb.trg_mir_device_info_gmdn_cts_last_modified before
    insert or update on halodb.mir_device_info_gmdn_cts
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_info_gmdn_cts_last_modified enable;

