-- liquibase formatted sql
-- changeset HALODB:1764329200278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_fk_parent.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_fk_parent.sql:null:45960740e252c3c05750db9cee6cc2265d728790:create

create index halodb.idx_meddra_tree_fk_parent on
    halodb.meddra_tree (
        fk_parent
    );

