-- liquibase formatted sql
-- changeset HALODB:1764329210802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_initial_reporter_info_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_initial_reporter_info_delete_log_deleted_rowid.sql:null:be6e76376e0a6cec6a5ba055c0cfc5cb3a709e3d:create

create index halodb.idx_mir_initial_reporter_info_delete_log_deleted_rowid on
    halodb.mir_initial_reporter_info_delete_log (
        deleted_rowid
    );

