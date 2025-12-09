-- liquibase formatted sql
-- changeset HALODB:1764329141283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_last_modified_date.sql:null:ec390695c51d2b44e9e535914d1394aa69c0f816:create

create index halodb.idx_gom_rmd_x_territory_last_modified_date on
    halodb.gom_rmd_x_territory (
        last_modified_date
    );

