-- liquibase formatted sql
-- changeset HALODB:1764329819579 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_search_configuration_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_search_configuration_last_modified.sql:null:7002538ce4c29d7e068250bd8ed2981ca6223da5:create

create or replace editionable trigger halodb.trg_gom_search_configuration_last_modified before
    insert or update on halodb.gom_search_configuration
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_search_configuration_last_modified enable;

