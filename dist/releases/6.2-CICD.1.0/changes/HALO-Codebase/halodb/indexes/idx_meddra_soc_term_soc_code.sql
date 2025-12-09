-- liquibase formatted sql
-- changeset HALODB:1764329199070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_soc_code.sql:null:2d5c8fdb1422216f09d7c426827a75df39afe638:create

create index halodb.idx_meddra_soc_term_soc_code on
    halodb.meddra_soc_term (
        soc_code
    );

