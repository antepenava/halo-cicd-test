-- liquibase formatted sql
-- changeset HALODB:1764329196202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_scope.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_scope.sql:null:d70419b03e2a16ba8ddb5653d00163cead493eac:create

create index halodb.idx_meddra_smq_content_term_scope on
    halodb.meddra_smq_content (
        term_scope
    );

