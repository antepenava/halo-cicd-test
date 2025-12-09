-- liquibase formatted sql
-- changeset HALODB:1764329743225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_data_load_templates_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_data_load_templates_last_modified.sql:null:2d0f5aec5d9f08171cad275e949ab5f255a6fad1:create

create or replace editionable trigger halodb.trg_gom_data_load_templates_last_modified before
    insert or update on halodb.gom_data_load_templates
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_data_load_templates_last_modified enable;

