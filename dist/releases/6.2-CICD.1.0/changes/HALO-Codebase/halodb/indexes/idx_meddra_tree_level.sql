-- liquibase formatted sql
-- changeset HALODB:1764329200523 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_level.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_level.sql:null:672b58bee414b1730b5c4e3449bd9d4599b214a8:create

create index halodb.idx_meddra_tree_level on
    halodb.meddra_tree (
        meddra_level
    );

