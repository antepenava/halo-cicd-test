-- liquibase formatted sql
-- changeset HALODB:1764329111447 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_delete_log_deleted_timestamp.sql:null:a9864f71c404116a0a1076dc91853c63b50cec65:create

create index halodb.idx_gom_collection_x_prd_flat_delete_log_deleted_timestamp on
    halodb.gom_collection_x_prd_flat_delete_log (
        deleted_timestamp
    );

