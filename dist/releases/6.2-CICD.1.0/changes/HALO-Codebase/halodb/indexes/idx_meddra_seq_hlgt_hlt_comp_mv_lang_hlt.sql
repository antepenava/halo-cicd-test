-- liquibase formatted sql
-- changeset HALODB:1764329188092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlt.sql:null:8bf6b73a794afd297598007628b2e0337a2d0445:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlt on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlt_code
    );

