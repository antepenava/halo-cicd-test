-- liquibase formatted sql
-- changeset HALODB:1764329198461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_mv_lang_soc_hlgt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_mv_lang_soc_hlgt_e.sql:null:1f246a1e0bd8db47e7428a678c9ced4b6dfec168:create

create unique index halodb.idx_meddra_soc_hlgt_comp_mv_lang_soc_hlgt_e on
    halodb.meddra_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code,
        entity_id
    );

