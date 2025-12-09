-- liquibase formatted sql
-- changeset HALODB:1764329111839 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_fk_x_prd_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_fk_x_prd_id.sql:null:0a9f8a6752b6f39d65a604f61804df5910a90cf0:create

create index halodb.idx_gom_collection_x_prd_flat_fk_x_prd_id on
    halodb.gom_collection_x_prd_flat (
        gom_collection_x_prd_id
    );

