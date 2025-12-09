-- liquibase formatted sql
-- changeset HALODB:1764329178180 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_language_code_u.sql:null:4618faba9a9f723560974d69aa02788f1ffde4bd:create

create index halodb.idx_meddra_hierarchy_language_code_u on
    halodb.meddra_hierarchy ( upper(language_code) );

