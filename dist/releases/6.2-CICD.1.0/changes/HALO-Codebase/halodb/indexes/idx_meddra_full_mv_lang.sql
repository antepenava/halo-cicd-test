-- liquibase formatted sql
-- changeset HALODB:1764329176516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang.sql:null:a90dd292752a981a96e4868cf0b98fbe3b52edbd:create

create index halodb.idx_meddra_full_mv_lang on
    halodb.meddra_full (
        meddra_version,
        language_code
    );

