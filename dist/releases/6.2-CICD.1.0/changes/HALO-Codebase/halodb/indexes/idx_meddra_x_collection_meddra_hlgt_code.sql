-- liquibase formatted sql
-- changeset HALODB:1764329201481 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_hlgt_code.sql:null:6176679f9c1196788382766fcfaefe583a8feb9e:create

create index halodb.idx_meddra_x_collection_meddra_hlgt_code on
    halodb.meddra_x_collection (
        meddra_hlgt_code
    );

