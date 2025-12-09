-- liquibase formatted sql
-- changeset HALODB:1764329200337 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_fk_parent_lang_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_fk_parent_lang_mv.sql:null:fb78067921ffbbd15cef736ca28d41a4ea8571ed:create

create index halodb.idx_meddra_tree_fk_parent_lang_mv on
    halodb.meddra_tree (
        fk_parent,
        language_code,
        meddra_version
    );

