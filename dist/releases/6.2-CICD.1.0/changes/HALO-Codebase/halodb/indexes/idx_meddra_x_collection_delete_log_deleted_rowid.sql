-- liquibase formatted sql
-- changeset HALODB:1764329201235 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_delete_log_deleted_rowid.sql:null:8c6d33f08ec38b3bc50e83035f23dc189fd60728:create

create index halodb.idx_meddra_x_collection_delete_log_deleted_rowid on
    halodb.meddra_x_collection_delete_log (
        deleted_rowid
    );

