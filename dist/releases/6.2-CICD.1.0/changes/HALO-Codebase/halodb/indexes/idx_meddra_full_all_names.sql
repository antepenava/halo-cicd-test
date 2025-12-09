-- liquibase formatted sql
-- changeset HALODB:1764329175275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_all_names.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_all_names.sql:null:2c3a8fbd96376d0edbd67b3bc546d12f814619d9:create

create index halodb.idx_meddra_full_all_names on
    halodb.meddra_full (
        all_names
    );

