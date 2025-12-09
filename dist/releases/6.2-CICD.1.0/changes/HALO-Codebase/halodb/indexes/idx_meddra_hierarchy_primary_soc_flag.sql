-- liquibase formatted sql
-- changeset HALODB:1764329178799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_primary_soc_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_primary_soc_flag.sql:null:6cf27e124cf4c6d32832134a1b44590f2d96ff3a:create

create index halodb.idx_meddra_hierarchy_primary_soc_flag on
    halodb.meddra_hierarchy (
        primary_soc_flag
    );

