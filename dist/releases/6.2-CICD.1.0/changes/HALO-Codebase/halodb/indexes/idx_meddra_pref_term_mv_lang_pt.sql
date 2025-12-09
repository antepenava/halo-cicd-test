-- liquibase formatted sql
-- changeset HALODB:1764329184191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_mv_lang_pt.sql:null:a48ac3ea1a4d4e5b31825bf8ccb9ecb7788a78c6:create

create index halodb.idx_meddra_pref_term_mv_lang_pt on
    halodb.meddra_pref_term (
        meddra_version,
        language_code,
        pt_code
    );

