-- liquibase formatted sql
-- changeset HALODB:1764329200778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_term_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_term_simplified.sql:null:21e490999847ed19add51f776340ff81fab1ea4f:create

create index halodb.idx_meddra_tree_term_simplified on
    halodb.meddra_tree (
        term_simplified
    );

