-- liquibase formatted sql
-- changeset HALODB:1764329184260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_mv_lang_pt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_mv_lang_pt_e.sql:null:0ba768da7c230fc7867aec3bb695df4c0df3dd9f:create

create unique index halodb.idx_meddra_pref_term_mv_lang_pt_e on
    halodb.meddra_pref_term (
        meddra_version,
        language_code,
        pt_code,
        entity_id
    );

