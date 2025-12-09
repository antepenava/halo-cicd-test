-- liquibase formatted sql
-- changeset HALODB:1764329192943 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_mv_lang_pt.sql:null:5a1016baab0ad272d7d66a9e7913097355f5401b:create

create index halodb.idx_meddra_seq_pref_term_mv_lang_pt on
    halodb.meddra_seq_pref_term (
        meddra_version,
        language_code,
        pt_code
    );

