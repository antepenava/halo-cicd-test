-- liquibase formatted sql
-- changeset HALODB:1764329195246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_language_code.sql:null:67be8d2fec9438c2e1381261ea9d95b346b8074a:create

create index halodb.idx_meddra_smq_content_language_code on
    halodb.meddra_smq_content (
        language_code
    );

