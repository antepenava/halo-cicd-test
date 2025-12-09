-- liquibase formatted sql
-- changeset HALODB:1764329195302 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_language_code_u.sql:null:9342f94f5fe6a4ae738aaf9eebb866b38cbc8ab4:create

create index halodb.idx_meddra_smq_content_language_code_u on
    halodb.meddra_smq_content ( upper(language_code) );

