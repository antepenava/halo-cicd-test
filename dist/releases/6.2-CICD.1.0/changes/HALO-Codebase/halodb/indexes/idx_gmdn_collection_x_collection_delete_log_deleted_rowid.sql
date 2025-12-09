-- liquibase formatted sql
-- changeset HALODB:1764329104552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_collection_x_collection_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_collection_x_collection_delete_log_deleted_rowid.sql:null:1a7a6084f7a7e58db04490fb0e86c5f5e8c6482d:create

create index halodb.idx_gmdn_collection_x_collection_delete_log_deleted_rowid on
    halodb.gmdn_collection_x_collection_delete_log (
        deleted_rowid
    );

