-- liquibase formatted sql
-- changeset HALODB:1764329200715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_term.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_term.sql:null:84601572b760f55bf37079955cf6fc3c297b3994:create

create index halodb.idx_meddra_tree_term on
    halodb.meddra_tree (
        term
    );

