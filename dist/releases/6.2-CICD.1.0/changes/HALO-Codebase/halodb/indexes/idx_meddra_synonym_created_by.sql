-- liquibase formatted sql
-- changeset HALODB:1764329199269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_created_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_created_by.sql:null:5caf6c18e9737f543f0feaa2d571f89f516e2991:create

create index halodb.idx_meddra_synonym_created_by on
    halodb.meddra_synonym (
        created_by
    );

