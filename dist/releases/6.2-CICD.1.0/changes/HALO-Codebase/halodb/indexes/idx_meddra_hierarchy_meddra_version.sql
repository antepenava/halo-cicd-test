-- liquibase formatted sql
-- changeset HALODB:1764329178316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_meddra_version.sql:null:0a513839f2aee68055993c8822560ed5f424c3fe:create

create index halodb.idx_meddra_hierarchy_meddra_version on
    halodb.meddra_hierarchy (
        meddra_version
    );

