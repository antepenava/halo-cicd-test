-- liquibase formatted sql
-- changeset HALODB:1764329198266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_mv_lang_hlgt.sql:null:cb8b9115b9542529265765510f1660dd40f7f3d0:create

create index halodb.idx_meddra_soc_hlgt_comp_mv_lang_hlgt on
    halodb.meddra_soc_hlgt_comp (
        meddra_version,
        language_code,
        hlgt_code
    );

