-- liquibase formatted sql
-- changeset HALODB:1764329815329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_territory_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_territory_last_modified.sql:null:4c28a96aa00067c9ca0030efe54296762ca06b04:create

create or replace editionable trigger halodb.trg_gom_rmd_x_territory_last_modified before
    insert or update on halodb.gom_rmd_x_territory
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rmd_x_territory_last_modified enable;

