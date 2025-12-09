-- liquibase formatted sql
-- changeset HALODB:1764329176012 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_language_code.sql:null:e7a470163381f457142e099b65ced4cd2f28adb0:create

create index halodb.idx_meddra_full_language_code on
    halodb.meddra_full (
        language_code
    );

