-- liquibase formatted sql
-- changeset HALODB:1764329199342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_created_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_created_date.sql:null:6d4c03c3b125166644b99203b17bcbb590f97949:create

create index halodb.idx_meddra_synonym_created_date on
    halodb.meddra_synonym (
        created_date
    );

