-- liquibase formatted sql
-- changeset HALODB:1764329111041 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_delete_log_deleted_timestamp.sql:null:ad2b19e77ba33238015b63cf7a9cab84b940c0f4:create

create index halodb.idx_gom_collection_x_prd_delete_log_deleted_timestamp on
    halodb.gom_collection_x_prd_delete_log (
        deleted_timestamp
    );

