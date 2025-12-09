-- liquibase formatted sql
-- changeset HALODB:1764329178440 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_mv_lang_hlgt.sql:null:ca332220a99bd7c44921626cd4ae6ca4ee8f13cb:create

create index halodb.idx_meddra_hierarchy_mv_lang_hlgt on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code,
        hlgt_code
    );

