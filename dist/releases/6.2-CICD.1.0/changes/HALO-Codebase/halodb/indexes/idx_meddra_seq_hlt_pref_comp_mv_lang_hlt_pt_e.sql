-- liquibase formatted sql
-- changeset HALODB:1764329189546 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_mv_lang_hlt_pt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_mv_lang_hlt_pt_e.sql:null:2cf2ca31830da5a46bb839a4680106b642f47684:create

create index halodb.idx_meddra_seq_hlt_pref_comp_mv_lang_hlt_pt_e on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code,
        pt_code,
        entity_id
    );

