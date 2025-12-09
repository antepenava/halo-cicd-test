-- liquibase formatted sql
-- changeset HALODB:1764329185205 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_language_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_language_name.sql:null:926d82ec5b4bd940fc7e47ad19151b55b97ca903:create

create index halodb.idx_meddra_release_language_name on
    halodb.meddra_release (
        language_name
    );

