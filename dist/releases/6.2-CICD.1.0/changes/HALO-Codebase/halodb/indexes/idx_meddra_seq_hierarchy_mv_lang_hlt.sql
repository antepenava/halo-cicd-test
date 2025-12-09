-- liquibase formatted sql
-- changeset HALODB:1764329186434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_mv_lang_hlt.sql:null:c925222315bef84cae74336c98ed4d7df3961b71:create

create index halodb.idx_meddra_seq_hierarchy_mv_lang_hlt on
    halodb.meddra_seq_hierarchy (
        meddra_version,
        language_code,
        hlt_code
    );

