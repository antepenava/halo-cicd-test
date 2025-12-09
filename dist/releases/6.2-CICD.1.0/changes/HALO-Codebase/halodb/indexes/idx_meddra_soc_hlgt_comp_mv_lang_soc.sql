-- liquibase formatted sql
-- changeset HALODB:1764329198322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_mv_lang_soc.sql:null:7fa6663239d99f7a7d4626b2828541178a650a54:create

create index halodb.idx_meddra_soc_hlgt_comp_mv_lang_soc on
    halodb.meddra_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code
    );

