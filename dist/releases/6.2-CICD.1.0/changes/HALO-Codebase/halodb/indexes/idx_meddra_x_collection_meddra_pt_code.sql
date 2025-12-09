-- liquibase formatted sql
-- changeset HALODB:1764329202050 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_pt_code.sql:null:79bd7180e37c803794aac940c13a5a8ecb057ad2:create

create index halodb.idx_meddra_x_collection_meddra_pt_code on
    halodb.meddra_x_collection (
        meddra_pt_code
    );

