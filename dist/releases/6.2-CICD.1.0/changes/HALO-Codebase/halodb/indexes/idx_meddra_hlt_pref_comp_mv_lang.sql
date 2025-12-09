-- liquibase formatted sql
-- changeset HALODB:1764329181731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_mv_lang.sql:null:401573f7bfbeb3229e5019fbca5a7e6bb04d891b:create

create index halodb.idx_meddra_hlt_pref_comp_mv_lang on
    halodb.meddra_hlt_pref_comp (
        meddra_version,
        language_code
    );

