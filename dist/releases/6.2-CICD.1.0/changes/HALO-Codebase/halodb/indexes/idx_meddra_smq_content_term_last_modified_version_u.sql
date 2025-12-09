-- liquibase formatted sql
-- changeset HALODB:1764329196089 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_last_modified_version_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_last_modified_version_u.sql:null:7274313f4fb8526c00c6dc8a9ba8eeb86cda5b94:create

create index halodb.idx_meddra_smq_content_term_last_modified_version_u on
    halodb.meddra_smq_content ( upper(term_last_modified_version) );

