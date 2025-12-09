-- liquibase formatted sql
-- changeset HALODB:1764329203142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_delete_log_session_id.sql:null:888bfff8f889688ac9846533222f38396da854c3:create

create index halodb.idx_mir_admin_info_delete_log_session_id on
    halodb.mir_admin_info_delete_log (
        session_id
    );

