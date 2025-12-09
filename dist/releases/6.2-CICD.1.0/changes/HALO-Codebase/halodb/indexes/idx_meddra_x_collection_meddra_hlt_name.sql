-- liquibase formatted sql
-- changeset HALODB:1764329201735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_hlt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_hlt_name.sql:null:65e84d042d9ae0651b8da5f836c9aa93ec1297be:create

create index halodb.idx_meddra_x_collection_meddra_hlt_name on
    halodb.meddra_x_collection (
        meddra_hlt_name
    );

