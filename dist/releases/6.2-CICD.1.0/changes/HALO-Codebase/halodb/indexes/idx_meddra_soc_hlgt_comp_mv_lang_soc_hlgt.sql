-- liquibase formatted sql
-- changeset HALODB:1764329198391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_mv_lang_soc_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_mv_lang_soc_hlgt.sql:null:d0c6c9efc33629b91025d34e95ad85a6436d95a6:create

create index halodb.idx_meddra_soc_hlgt_comp_mv_lang_soc_hlgt on
    halodb.meddra_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code
    );

