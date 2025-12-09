-- liquibase formatted sql
-- changeset HALODB:1764329184130 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_mv_lang.sql:null:ba156204005c730ad9d77263544961d736179d40:create

create index halodb.idx_meddra_pref_term_mv_lang on
    halodb.meddra_pref_term (
        meddra_version,
        language_code
    );

