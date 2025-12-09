-- liquibase formatted sql
-- changeset HALODB:1764329186373 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_mv_lang_hlgt.sql:null:28d39e8f382004b6b41a31e1276cdc3abe4d41af:create

create index halodb.idx_meddra_seq_hierarchy_mv_lang_hlgt on
    halodb.meddra_seq_hierarchy (
        meddra_version,
        language_code,
        hlgt_code
    );

