-- liquibase formatted sql
-- changeset HALODB:1764329200220 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_code.sql:null:c197288c49d8c0d91b9881c57c4d42214c2321dc:create

create index halodb.idx_meddra_tree_code on
    halodb.meddra_tree (
        meddra_code
    );

