-- liquibase formatted sql
-- changeset HALODB:1764329181789 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_mv_lang_hlt.sql:null:fd7f64aa2c49291ab772fbf56e562cb4995f67f9:create

create index halodb.idx_meddra_hlt_pref_comp_mv_lang_hlt on
    halodb.meddra_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code
    );

