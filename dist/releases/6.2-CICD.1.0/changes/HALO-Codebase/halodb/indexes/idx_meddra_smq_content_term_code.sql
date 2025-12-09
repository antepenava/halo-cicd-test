-- liquibase formatted sql
-- changeset HALODB:1764329195978 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_code.sql:null:9943a9a5a0f259bc27a6006f9fa49433c9b6dfb2:create

create index halodb.idx_meddra_smq_content_term_code on
    halodb.meddra_smq_content (
        term_code
    );

