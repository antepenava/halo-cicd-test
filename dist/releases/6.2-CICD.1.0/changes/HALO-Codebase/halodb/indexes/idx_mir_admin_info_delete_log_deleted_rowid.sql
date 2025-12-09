-- liquibase formatted sql
-- changeset HALODB:1764329202943 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_delete_log_deleted_rowid.sql:null:0fb8633d3ed71de02dc0c63bd536f33602d0a44f:create

create index halodb.idx_mir_admin_info_delete_log_deleted_rowid on
    halodb.mir_admin_info_delete_log (
        deleted_rowid
    );

