-- liquibase formatted sql
-- changeset HALODB:1764329176656 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang_hlt.sql:null:699c16d9e5b8800c69d6b55700355fb13c24a23e:create

create index halodb.idx_meddra_full_mv_lang_hlt on
    halodb.meddra_full (
        meddra_version,
        language_code,
        hlt_code
    );

