-- liquibase formatted sql
-- changeset HALODB:1764329185136 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_language_code_u.sql:null:fee16f4fba7aec1d2f429162db14597e47ee31cb:create

create index halodb.idx_meddra_release_language_code_u on
    halodb.meddra_release ( upper(language_code) );

