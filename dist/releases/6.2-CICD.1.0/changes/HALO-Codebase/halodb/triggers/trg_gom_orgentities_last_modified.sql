-- liquibase formatted sql
-- changeset HALODB:1764329806340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentities_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentities_last_modified.sql:null:4a1a90dff4b66800ea2762d49c179fa7e4aa17bd:create

create or replace editionable trigger halodb.trg_gom_orgentities_last_modified before
    insert or update on halodb.gom_orgentities
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_orgentities_last_modified enable;

