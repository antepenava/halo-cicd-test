-- liquibase formatted sql
-- changeset HALODB:1764329106644 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_x_collection_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_x_collection_delete_log_deleted_timestamp.sql:null:79c29f06bb71c922d26b491a19d673366e38c0eb:create

create index halodb.idx_gmdn_x_collection_delete_log_deleted_timestamp on
    halodb.gmdn_x_collection_delete_log (
        deleted_timestamp
    );

