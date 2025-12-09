-- liquibase formatted sql
-- changeset HALODB:1764329201675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_hlt_code.sql:null:a2c657ebd2fc0ba3b45ef7901866bc2245053333:create

create index halodb.idx_meddra_x_collection_meddra_hlt_code on
    halodb.meddra_x_collection (
        meddra_hlt_code
    );

