-- liquibase formatted sql
-- changeset HALODB:1764329176585 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang_hlgt.sql:null:f202651a966c3a633117001f45891d053cc82347:create

create index halodb.idx_meddra_full_mv_lang_hlgt on
    halodb.meddra_full (
        meddra_version,
        language_code,
        hlgt_code
    );

