-- liquibase formatted sql
-- changeset HALODB:1764329210940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_initial_reporter_info_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_initial_reporter_info_delete_log_session_id.sql:null:1a97b91e694fd1c6282de3d90afa849094742049:create

create index halodb.idx_mir_initial_reporter_info_delete_log_session_id on
    halodb.mir_initial_reporter_info_delete_log (
        session_id
    );

