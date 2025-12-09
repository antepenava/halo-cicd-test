-- liquibase formatted sql
-- changeset HALODB:1764329178376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_mv_lang.sql:null:4f7d196053c590b85d71169feecb8f20c891cb61:create

create index halodb.idx_meddra_hierarchy_mv_lang on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code
    );

