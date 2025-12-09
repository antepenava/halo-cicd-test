-- liquibase formatted sql
-- changeset HALODB:1764329202507 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_mr_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_mr_pt.sql:null:132811737daaba6a2e66ebdef56b0ab031767865:create

create index halodb.idx_meddra_x_collection_mr_pt on
    halodb.meddra_x_collection (
        collection_id,
        collection_revision,
        meddra_pt_code
    );

