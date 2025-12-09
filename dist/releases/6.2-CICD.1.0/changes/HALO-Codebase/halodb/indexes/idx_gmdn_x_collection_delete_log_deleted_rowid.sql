-- liquibase formatted sql
-- changeset HALODB:1764329106582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_x_collection_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_x_collection_delete_log_deleted_rowid.sql:null:bc5b44f4014889635ba72fde2677ad8bd54d3e8b:create

create index halodb.idx_gmdn_x_collection_delete_log_deleted_rowid on
    halodb.gmdn_x_collection_delete_log (
        deleted_rowid
    );

