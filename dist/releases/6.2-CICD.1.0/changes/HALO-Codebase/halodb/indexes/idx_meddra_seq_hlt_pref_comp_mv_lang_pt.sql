-- liquibase formatted sql
-- changeset HALODB:1764329189617 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_mv_lang_pt.sql:null:c8f4ecebdc2a1758404230b0c4b2489ba44a9a9f:create

create index halodb.idx_meddra_seq_hlt_pref_comp_mv_lang_pt on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version,
        language_code,
        pt_code
    );

