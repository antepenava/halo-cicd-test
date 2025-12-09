-- liquibase formatted sql
-- changeset HALODB:1764329189389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_mv_lang_hlt.sql:null:5f3b0697c95534f20feb53f3d0309e447f3a34d4:create

create index halodb.idx_meddra_seq_hlt_pref_comp_mv_lang_hlt on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code
    );

