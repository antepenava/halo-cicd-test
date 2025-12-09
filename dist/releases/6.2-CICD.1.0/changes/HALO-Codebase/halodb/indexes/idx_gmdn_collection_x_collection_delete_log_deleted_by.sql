-- liquibase formatted sql
-- changeset HALODB:1764329104470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_collection_x_collection_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_collection_x_collection_delete_log_deleted_by.sql:null:016a9a56ba7aa7fe4e18858ddc6490e773b91f12:create

create index halodb.idx_gmdn_collection_x_collection_delete_log_deleted_by on
    halodb.gmdn_collection_x_collection_delete_log (
        deleted_by
    );

