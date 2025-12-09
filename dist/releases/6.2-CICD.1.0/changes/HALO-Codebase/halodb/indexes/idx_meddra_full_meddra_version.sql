-- liquibase formatted sql
-- changeset HALODB:1764329176446 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_meddra_version.sql:null:b0bfc4a1d50481811e9a0f0b42910ef2065da1b2:create

create index halodb.idx_meddra_full_meddra_version on
    halodb.meddra_full (
        meddra_version
    );

