-- liquibase formatted sql
-- changeset HALODB:1764329201044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_collection_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_collection_revision.sql:null:1a82c88fbff5a3da2c128e9088b0fae66bcdd7c4:create

create index halodb.idx_meddra_x_collection_collection_revision on
    halodb.meddra_x_collection (
        collection_revision
    );

