-- liquibase formatted sql
-- changeset HALODB:1764329188031 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt_e.sql:null:82d45e87b74e9fd080e17e0390bfb4d1b5fb8dc1:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt_e on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code,
        hlt_code,
        entity_id
    );

