-- liquibase formatted sql
-- changeset HALODB:1764329200581 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_meddra_version.sql:null:dcf9c5285c1a88d7265f9c54a418199a612065db:create

create index halodb.idx_meddra_tree_meddra_version on
    halodb.meddra_tree (
        meddra_version
    );

