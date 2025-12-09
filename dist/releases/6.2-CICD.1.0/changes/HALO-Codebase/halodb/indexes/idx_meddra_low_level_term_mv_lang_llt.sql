-- liquibase formatted sql
-- changeset HALODB:1764329183616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_mv_lang_llt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_mv_lang_llt.sql:null:7479f436027c92cdc704e7191137fa5b412f7ac6:create

create index halodb.idx_meddra_low_level_term_mv_lang_llt on
    halodb.meddra_low_level_term (
        meddra_version,
        language_code,
        llt_code
    );

