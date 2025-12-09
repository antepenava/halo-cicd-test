-- liquibase formatted sql
-- changeset HALODB:1764329111395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_delete_log_deleted_rowid.sql:null:77f626bab0a16e64686bc214262bcce3d1a8e41a:create

create index halodb.idx_gom_collection_x_prd_flat_delete_log_deleted_rowid on
    halodb.gom_collection_x_prd_flat_delete_log (
        deleted_rowid
    );

