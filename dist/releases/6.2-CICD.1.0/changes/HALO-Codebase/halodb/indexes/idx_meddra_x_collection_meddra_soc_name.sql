-- liquibase formatted sql
-- changeset HALODB:1764329202375 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_soc_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_soc_name.sql:null:f873fc27ec90b788d88a45e0cd88768a6ef2092a:create

create index halodb.idx_meddra_x_collection_meddra_soc_name on
    halodb.meddra_x_collection (
        meddra_soc_name
    );

