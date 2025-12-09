-- liquibase formatted sql
-- changeset HALODB:1764329178628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_mv_lang_pt_hlt_hlgt_soc_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_mv_lang_pt_hlt_hlgt_soc_e.sql:null:998823a83e383dc2530f20e279cb8cfbfd18142c:create

create index halodb.idx_meddra_hierarchy_mv_lang_pt_hlt_hlgt_soc_e on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code,
        pt_code,
        hlt_code,
        hlgt_code,
        soc_code,
        entity_id
    );

