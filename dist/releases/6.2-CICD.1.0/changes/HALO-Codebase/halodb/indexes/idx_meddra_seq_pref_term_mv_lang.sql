-- liquibase formatted sql
-- changeset HALODB:1764329192879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_mv_lang.sql:null:a3fcca877ea5ebe0963f29cf9fb4be39024163a6:create

create index halodb.idx_meddra_seq_pref_term_mv_lang on
    halodb.meddra_seq_pref_term (
        meddra_version,
        language_code
    );

