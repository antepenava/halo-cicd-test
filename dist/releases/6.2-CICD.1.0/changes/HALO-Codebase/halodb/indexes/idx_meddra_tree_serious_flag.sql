-- liquibase formatted sql
-- changeset HALODB:1764329200649 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_serious_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_serious_flag.sql:null:11e2dfb7c85ac06d572c39890c957137c3cd671b:create

create index halodb.idx_meddra_tree_serious_flag on
    halodb.meddra_tree (
        serious_flag
    );

