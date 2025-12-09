-- liquibase formatted sql
-- changeset HALODB:1764329210848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_initial_reporter_info_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_initial_reporter_info_delete_log_deleted_timestamp.sql:null:7aa7cf343905c165699d52746238aeaec1a9b5ec:create

create index halodb.idx_mir_initial_reporter_info_delete_log_deleted_timestamp on
    halodb.mir_initial_reporter_info_delete_log (
        deleted_timestamp
    );

