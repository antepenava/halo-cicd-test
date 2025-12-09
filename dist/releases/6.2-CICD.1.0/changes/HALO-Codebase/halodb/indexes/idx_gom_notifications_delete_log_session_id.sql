-- liquibase formatted sql
-- changeset HALODB:1764329133411 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_delete_log_session_id.sql:null:0ae4c87ca10dfe1315ec100deeb28fc3b6c9684f:create

create index halodb.idx_gom_notifications_delete_log_session_id on
    halodb.gom_notifications_delete_log (
        session_id
    );

