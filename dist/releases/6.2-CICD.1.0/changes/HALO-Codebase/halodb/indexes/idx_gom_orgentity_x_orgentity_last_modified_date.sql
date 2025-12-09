-- liquibase formatted sql
-- changeset HALODB:1764329134947 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_last_modified_date.sql:null:32c1a7d5c64926a2b93c1bfb38fc5b11c5f6ee5a:create

create index halodb.idx_gom_orgentity_x_orgentity_last_modified_date on
    halodb.gom_orgentity_x_orgentity (
        last_modified_date
    );

