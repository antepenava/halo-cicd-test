-- liquibase formatted sql
-- changeset HALODB:1764329175399 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_deprecated_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_deprecated_flag.sql:null:2a79ec8c432b79358eaa947e82d2440d8b733745:create

create index halodb.idx_meddra_full_deprecated_flag on
    halodb.meddra_full (
        llt_deprecated_flag
    );

