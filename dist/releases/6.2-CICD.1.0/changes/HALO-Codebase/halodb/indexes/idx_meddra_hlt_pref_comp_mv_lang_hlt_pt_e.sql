-- liquibase formatted sql
-- changeset HALODB:1764329181919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_mv_lang_hlt_pt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_mv_lang_hlt_pt_e.sql:null:380195a3073558f1f44fff7e9aa51792ebe53626:create

create unique index halodb.idx_meddra_hlt_pref_comp_mv_lang_hlt_pt_e on
    halodb.meddra_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code,
        pt_code,
        entity_id
    );

