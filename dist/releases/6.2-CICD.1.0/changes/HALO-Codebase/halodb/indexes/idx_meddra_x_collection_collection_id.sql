-- liquibase formatted sql
-- changeset HALODB:1764329200919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_collection_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_collection_id.sql:null:ef9e07b12a9543b6f9ceabf54fb461661af870c5:create

create index halodb.idx_meddra_x_collection_collection_id on
    halodb.meddra_x_collection (
        collection_id
    );

