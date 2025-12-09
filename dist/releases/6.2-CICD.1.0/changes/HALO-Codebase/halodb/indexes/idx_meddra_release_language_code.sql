-- liquibase formatted sql
-- changeset HALODB:1764329185074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_language_code.sql:null:b4c6f41f38c5907640c5c94fbf6df1a5fbd8afec:create

create index halodb.idx_meddra_release_language_code on
    halodb.meddra_release (
        language_code
    );

