-- liquibase formatted sql
-- changeset HALODB:1764329176896 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang_soc.sql:null:95f80fcb6653ca05671099ab9037145d57aa0f62:create

create index halodb.idx_meddra_full_mv_lang_soc on
    halodb.meddra_full (
        meddra_version,
        language_code,
        soc_code
    );

