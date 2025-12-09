-- liquibase formatted sql
-- changeset HALODB:1764329196318 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_status_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_status_u.sql:null:d5db511478bc4440a06e295891899573a73788f1:create

create index halodb.idx_meddra_smq_content_term_status_u on
    halodb.meddra_smq_content ( upper(term_status) );

