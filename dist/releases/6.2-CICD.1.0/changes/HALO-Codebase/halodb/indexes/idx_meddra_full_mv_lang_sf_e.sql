-- liquibase formatted sql
-- changeset HALODB:1764329176830 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang_sf_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang_sf_e.sql:null:98c9168aed769ab5e11b6d165be044402ff47cab:create

create index halodb.idx_meddra_full_mv_lang_sf_e on
    halodb.meddra_full (
        meddra_version,
        language_code,
        serious_flag,
        entity_id
    );

