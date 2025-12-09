-- liquibase formatted sql
-- changeset HALODB:1764329180689 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_mv_lang_hlgt_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_mv_lang_hlgt_hlt.sql:null:20936182aa62b7262ff7c10ec7e3be915bfcb71f:create

create index halodb.idx_meddra_hlgt_hlt_comp_mv_lang_hlgt_hlt on
    halodb.meddra_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code,
        hlt_code
    );

