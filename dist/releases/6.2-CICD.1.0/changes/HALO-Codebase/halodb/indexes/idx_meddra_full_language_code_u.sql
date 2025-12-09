-- liquibase formatted sql
-- changeset HALODB:1764329176078 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_language_code_u.sql:null:22275411f73b3f11b5566102440ae766807e4af5:create

create index halodb.idx_meddra_full_language_code_u on
    halodb.meddra_full ( upper(language_code) );

