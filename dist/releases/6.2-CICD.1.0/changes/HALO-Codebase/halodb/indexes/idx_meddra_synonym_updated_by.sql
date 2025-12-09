-- liquibase formatted sql
-- changeset HALODB:1764329200106 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_updated_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_updated_by.sql:null:2249faef8af3ab80276b33a2b2f48c8dd482a7a8:create

create index halodb.idx_meddra_synonym_updated_by on
    halodb.meddra_synonym (
        updated_by
    );

