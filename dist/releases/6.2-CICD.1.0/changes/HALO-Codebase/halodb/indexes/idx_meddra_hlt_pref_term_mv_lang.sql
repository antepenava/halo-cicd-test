-- liquibase formatted sql
-- changeset HALODB:1764329182509 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_mv_lang.sql:null:4f8b0dad22824baca345ccdf21db5d016c3531db:create

create index halodb.idx_meddra_hlt_pref_term_mv_lang on
    halodb.meddra_hlt_pref_term (
        meddra_version,
        language_code
    );

