-- liquibase formatted sql
-- changeset HALODB:1764329176964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_primary_soc_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_primary_soc_flag.sql:null:9ebb794c4f0d449a8e57c9e1caa94aed4cdf9cf5:create

create index halodb.idx_meddra_full_primary_soc_flag on
    halodb.meddra_full (
        primary_soc_flag
    );

