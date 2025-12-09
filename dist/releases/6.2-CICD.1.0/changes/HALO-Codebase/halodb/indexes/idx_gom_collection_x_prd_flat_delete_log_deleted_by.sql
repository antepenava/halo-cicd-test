-- liquibase formatted sql
-- changeset HALODB:1764329111340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_delete_log_deleted_by.sql:null:e2c48d4680251420f342d59892ccb46b739411ed:create

create index halodb.idx_gom_collection_x_prd_flat_delete_log_deleted_by on
    halodb.gom_collection_x_prd_flat_delete_log (
        deleted_by
    );

