-- liquibase formatted sql
-- changeset HALODB:1764329201546 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_hlgt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_hlgt_name.sql:null:381bbd0c1f254db246824dc0fd499fdd2ced464d:create

create index halodb.idx_meddra_x_collection_meddra_hlgt_name on
    halodb.meddra_x_collection (
        meddra_hlgt_name
    );

