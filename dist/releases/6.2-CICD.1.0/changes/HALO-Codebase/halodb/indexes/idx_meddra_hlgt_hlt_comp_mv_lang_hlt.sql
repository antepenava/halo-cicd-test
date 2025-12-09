-- liquibase formatted sql
-- changeset HALODB:1764329180811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_mv_lang_hlt.sql:null:3ec1c55dd34d10619d1140f533389cb4bdc29c33:create

create index halodb.idx_meddra_hlgt_hlt_comp_mv_lang_hlt on
    halodb.meddra_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlt_code
    );

