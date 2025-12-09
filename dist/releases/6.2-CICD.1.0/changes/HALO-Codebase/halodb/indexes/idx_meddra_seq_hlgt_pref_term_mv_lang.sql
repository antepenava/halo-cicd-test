-- liquibase formatted sql
-- changeset HALODB:1764329188674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_mv_lang.sql:null:e3983f00f6fa5edada6cf7e9afe94d8ce91dff36:create

create index halodb.idx_meddra_seq_hlgt_pref_term_mv_lang on
    halodb.meddra_seq_hlgt_pref_term (
        meddra_version,
        language_code
    );

