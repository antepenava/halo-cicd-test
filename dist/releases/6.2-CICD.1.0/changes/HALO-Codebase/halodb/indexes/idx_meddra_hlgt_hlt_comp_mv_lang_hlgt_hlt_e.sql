-- liquibase formatted sql
-- changeset HALODB:1764329180754 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_mv_lang_hlgt_hlt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_mv_lang_hlgt_hlt_e.sql:null:df433016e3742a9eab7cce68fb6f2be5b652b138:create

create unique index halodb.idx_meddra_hlgt_hlt_comp_mv_lang_hlgt_hlt_e on
    halodb.meddra_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code,
        hlt_code,
        entity_id
    );

