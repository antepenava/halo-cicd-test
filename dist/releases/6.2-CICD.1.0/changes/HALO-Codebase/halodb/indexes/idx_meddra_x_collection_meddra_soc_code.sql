-- liquibase formatted sql
-- changeset HALODB:1764329202310 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_soc_code.sql:null:de84bbae1d72aedeefef13dfb49238e4d4e0d87b:create

create index halodb.idx_meddra_x_collection_meddra_soc_code on
    halodb.meddra_x_collection (
        meddra_soc_code
    );

