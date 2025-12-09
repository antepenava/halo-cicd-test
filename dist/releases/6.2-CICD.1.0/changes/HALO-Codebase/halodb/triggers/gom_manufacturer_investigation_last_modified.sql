-- liquibase formatted sql
-- changeset HALODB:1764329735478 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_manufacturer_investigation_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_manufacturer_investigation_last_modified.sql:null:bcef33811a103f7c14910b6ed845f3397ccc1e03:create

create or replace editionable trigger halodb.gom_manufacturer_investigation_last_modified before
    insert or update on halodb.gom_dev_mfr_inv
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.gom_manufacturer_investigation_last_modified enable;

