-- liquibase formatted sql
-- changeset HALODB:1764329141219 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_entity_id.sql:null:0ebb2a73f706078b47ff1c81d912e6604f8bf038:create

create index halodb.idx_gom_rmd_x_territory_entity_id on
    halodb.gom_rmd_x_territory (
        entity_id
    );

