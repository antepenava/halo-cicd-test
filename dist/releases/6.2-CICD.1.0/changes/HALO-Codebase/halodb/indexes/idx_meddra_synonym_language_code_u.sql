-- liquibase formatted sql
-- changeset HALODB:1764329199485 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_language_code_u.sql:null:9adccf05fbd371b6075ee5eab84f8b475b7c5a17:create

create index halodb.idx_meddra_synonym_language_code_u on
    halodb.meddra_synonym ( upper(language_code) );

