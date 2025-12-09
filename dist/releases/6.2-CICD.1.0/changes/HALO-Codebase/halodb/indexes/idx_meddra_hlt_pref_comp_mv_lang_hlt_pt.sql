-- liquibase formatted sql
-- changeset HALODB:1764329181852 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_mv_lang_hlt_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_mv_lang_hlt_pt.sql:null:ad519110f5c0ac9075d78729d50875be7c2d843c:create

create index halodb.idx_meddra_hlt_pref_comp_mv_lang_hlt_pt on
    halodb.meddra_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code,
        pt_code
    );

