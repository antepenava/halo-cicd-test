-- liquibase formatted sql
-- changeset HALODB:1764329200402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_gender_specific_flag.sql:null:0283a1cd824a8cd2b26fd822c6117eef856bd1fb:create

create index halodb.idx_meddra_tree_gender_specific_flag on
    halodb.meddra_tree (
        gender_specific_flag
    );

