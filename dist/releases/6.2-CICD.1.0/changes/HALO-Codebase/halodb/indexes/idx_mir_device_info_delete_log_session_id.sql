-- liquibase formatted sql
-- changeset HALODB:1764329207887 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_delete_log_session_id.sql:null:29919d0ec15eb06609fc4f11411e32cef98445ff:create

create index halodb.idx_mir_device_info_delete_log_session_id on
    halodb.mir_device_info_delete_log (
        session_id
    );

