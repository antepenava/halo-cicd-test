-- liquibase formatted sql
-- changeset HALODB:1764329195768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_addition_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_addition_version.sql:null:4911fad164882cd8c3650dfd97f3fba64d23836e:create

create index halodb.idx_meddra_smq_content_term_addition_version on
    halodb.meddra_smq_content (
        term_addition_version
    );

