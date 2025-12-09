-- liquibase formatted sql
-- changeset HALODB:1764329178117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_language_code.sql:null:b5c852c08b92180c5cd8db28393567ad8fe1db3f:create

create index halodb.idx_meddra_hierarchy_language_code on
    halodb.meddra_hierarchy (
        language_code
    );

