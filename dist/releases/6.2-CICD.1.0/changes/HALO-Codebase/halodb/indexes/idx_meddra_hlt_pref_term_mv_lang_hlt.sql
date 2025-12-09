-- liquibase formatted sql
-- changeset HALODB:1764329182569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_mv_lang_hlt.sql:null:6ac7a56eb7d8980e6f6b521ac1d3a375c97539a0:create

create index halodb.idx_meddra_hlt_pref_term_mv_lang_hlt on
    halodb.meddra_hlt_pref_term (
        meddra_version,
        language_code,
        hlt_code
    );

