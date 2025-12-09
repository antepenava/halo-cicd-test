-- liquibase formatted sql
-- changeset HALODB:1764329881320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_term_level_x_collection_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_term_level_x_collection_last_modified.sql:null:de12cadd0b05af15d626be01b4a2bd478063ae5a:create

create or replace editionable trigger halodb.trg_term_level_x_collection_last_modified before
    insert or update on halodb.term_level_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_term_level_x_collection_last_modified enable;

