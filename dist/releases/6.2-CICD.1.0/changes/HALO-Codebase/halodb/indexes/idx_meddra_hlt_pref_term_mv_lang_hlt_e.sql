-- liquibase formatted sql
-- changeset HALODB:1764329182630 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_mv_lang_hlt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_mv_lang_hlt_e.sql:null:6e5323e20b7dea139a048f430c77478950de2f88:create

create unique index halodb.idx_meddra_hlt_pref_term_mv_lang_hlt_e on
    halodb.meddra_hlt_pref_term (
        meddra_version,
        language_code,
        hlt_code,
        entity_id
    );

