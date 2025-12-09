-- liquibase formatted sql
-- changeset HALODB:1764329190268 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_mv_lang.sql:null:f65ee23ca24a6c65cd28e49c51e519d0c3199343:create

create index halodb.idx_meddra_seq_hlt_pref_term_mv_lang on
    halodb.meddra_seq_hlt_pref_term (
        meddra_version,
        language_code
    );

