-- liquibase formatted sql
-- changeset HALODB:1764329210748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_initial_reporter_info_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_initial_reporter_info_delete_log_deleted_by.sql:null:45c8d116b124f2d3d1f3f69ca5dd97d4c96646cd:create

create index halodb.idx_mir_initial_reporter_info_delete_log_deleted_by on
    halodb.mir_initial_reporter_info_delete_log (
        deleted_by
    );

