-- liquibase formatted sql
-- changeset HALODB:1764329195927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_category_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_category_u.sql:null:992c334e6220ee891fcf1add6e0c7bf8ecd5c0de:create

create index halodb.idx_meddra_smq_content_term_category_u on
    halodb.meddra_smq_content ( upper(term_category) );

