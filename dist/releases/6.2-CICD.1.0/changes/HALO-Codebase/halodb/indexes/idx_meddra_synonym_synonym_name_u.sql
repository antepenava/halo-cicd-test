-- liquibase formatted sql
-- changeset HALODB:1764329200041 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_synonym_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_synonym_name_u.sql:null:a102e4c32994cb28be0d3c3b3eade6379b00b138:create

create index halodb.idx_meddra_synonym_synonym_name_u on
    halodb.meddra_synonym ( upper(synonym_name) );

