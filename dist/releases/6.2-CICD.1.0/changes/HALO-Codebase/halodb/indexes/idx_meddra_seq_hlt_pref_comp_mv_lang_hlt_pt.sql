-- liquibase formatted sql
-- changeset HALODB:1764329189470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_mv_lang_hlt_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_mv_lang_hlt_pt.sql:null:0ab4f6a7c8b62fe1673ee5d28219db0ef4f12f85:create

create index halodb.idx_meddra_seq_hlt_pref_comp_mv_lang_hlt_pt on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code,
        pt_code
    );

