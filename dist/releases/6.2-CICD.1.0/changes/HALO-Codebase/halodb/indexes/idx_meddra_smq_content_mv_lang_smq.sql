-- liquibase formatted sql
-- changeset HALODB:1764329195598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_mv_lang_smq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_mv_lang_smq.sql:null:1e1fa0f79f7ca3f793ce5f582f8c3a453baa1338:create

create index halodb.idx_meddra_smq_content_mv_lang_smq on
    halodb.meddra_smq_content (
        meddra_version,
        language_code,
        smq_code
    );

