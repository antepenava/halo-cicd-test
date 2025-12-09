-- liquibase formatted sql
-- changeset HALODB:1764329177628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_soc_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_soc_name_simplified.sql:null:39d127746c755e161abf7d0ef18d79e85d3d0938:create

create index halodb.idx_meddra_full_soc_name_simplified on
    halodb.meddra_full (
        soc_name_simplified
    );

