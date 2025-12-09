-- liquibase formatted sql
-- changeset HALODB:1764329186638 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_mv_lang_soc_hlgt_hlt_pt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_mv_lang_soc_hlgt_hlt_pt_e.sql:null:7e9c08b7e394b6a44888bb07d2eb136c622a2723:create

create index halodb.idx_meddra_seq_hierarchy_mv_lang_soc_hlgt_hlt_pt_e on
    halodb.meddra_seq_hierarchy (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code,
        hlt_code,
        pt_code,
        entity_id
    );

