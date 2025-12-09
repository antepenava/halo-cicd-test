-- liquibase formatted sql
-- changeset HALODB:1764329104616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_collection_x_collection_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_collection_x_collection_delete_log_deleted_timestamp.sql:null:de53424a1c12d0991c9cb755c11b8b2d7202902a:create

create index halodb.idx_gmdn_collection_x_collection_delete_log_deleted_timestamp on
    halodb.gmdn_collection_x_collection_delete_log (
        deleted_timestamp
    );

