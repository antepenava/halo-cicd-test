-- liquibase formatted sql
-- changeset HALODB:1764329112272 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_last_modified_date.sql:null:5fafa27ea813c58549cc73aa30cdeea3f7c55967:create

create index halodb.idx_gom_collection_x_prd_last_modified_date on
    halodb.gom_collection_x_prd (
        last_modified_date
    );

