-- liquibase formatted sql
-- changeset HALODB:1764329177569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_soc_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_soc_name.sql:null:406b4a870f56bbeb73da74f09ca3372a1f9216a7:create

create index halodb.idx_meddra_full_soc_name on
    halodb.meddra_full (
        soc_name
    );

