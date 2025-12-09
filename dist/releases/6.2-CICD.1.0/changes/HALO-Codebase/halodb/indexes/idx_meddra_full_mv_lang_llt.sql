-- liquibase formatted sql
-- changeset HALODB:1764329176716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang_llt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang_llt.sql:null:6985c9b3c30762872f18a49901e2fa8e6cf135e1:create

create index halodb.idx_meddra_full_mv_lang_llt on
    halodb.meddra_full (
        meddra_version,
        language_code,
        llt_code
    );

