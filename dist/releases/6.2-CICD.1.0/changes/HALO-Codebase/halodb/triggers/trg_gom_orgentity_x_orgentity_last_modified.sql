-- liquibase formatted sql
-- changeset HALODB:1764329806911 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_orgentity_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_orgentity_last_modified.sql:null:ff94573a7c6f1a713f3c06fa9af5ef90ebacb645:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_last_modified before
    insert or update on halodb.gom_orgentity_x_orgentity
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_last_modified disable;

