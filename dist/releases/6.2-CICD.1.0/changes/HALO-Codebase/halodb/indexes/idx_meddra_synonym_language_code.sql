-- liquibase formatted sql
-- changeset HALODB:1764329199409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_language_code.sql:null:1c6cc0850f056d9a113e9684c1d95d9c6aeeb9f8:create

create index halodb.idx_meddra_synonym_language_code on
    halodb.meddra_synonym (
        language_code
    );

