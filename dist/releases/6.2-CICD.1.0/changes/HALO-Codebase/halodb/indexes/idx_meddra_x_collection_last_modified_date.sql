-- liquibase formatted sql
-- changeset HALODB:1764329201418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_last_modified_date.sql:null:8cb4c62e48ab2e15c1cf73f8924bdece8986a83e:create

create index halodb.idx_meddra_x_collection_last_modified_date on
    halodb.meddra_x_collection (
        last_modified_date
    );

