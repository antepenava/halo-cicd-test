-- liquibase formatted sql
-- changeset HALODB:1764329135490 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_delete_log_deleted_rowid.sql:null:4efe8b10a5c8f2694335f87b74b314f6315a352f:create

create index halodb.idx_gom_process_child_delete_log_deleted_rowid on
    halodb.gom_process_child_delete_log (
        deleted_rowid
    );

