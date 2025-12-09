-- liquibase formatted sql
-- changeset HALODB:1764329195876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_category.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_category.sql:null:8d65b9c9b8214b1335dfa4adedb4e3ed4d5d42be:create

create index halodb.idx_meddra_smq_content_term_category on
    halodb.meddra_smq_content (
        term_category
    );

