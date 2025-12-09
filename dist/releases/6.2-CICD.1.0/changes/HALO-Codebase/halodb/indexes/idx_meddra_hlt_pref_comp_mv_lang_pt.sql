-- liquibase formatted sql
-- changeset HALODB:1764329181984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_mv_lang_pt.sql:null:e97c9bb57edd64a653217e14eacca8059a71f790:create

create index halodb.idx_meddra_hlt_pref_comp_mv_lang_pt on
    halodb.meddra_hlt_pref_comp (
        meddra_version,
        language_code,
        pt_code
    );

