-- liquibase formatted sql
-- changeset HALODB:1764329202885 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_delete_log_deleted_by.sql:null:690e8d07829ce2af5273f526256597e09c380c69:create

create index halodb.idx_mir_admin_info_delete_log_deleted_by on
    halodb.mir_admin_info_delete_log (
        deleted_by
    );

