-- liquibase formatted sql
-- changeset HALODB:1764329148376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_delete_log_session_id.sql:null:01ae85fc3bcb488dfa0369655fc25292dd362c43:create

create index halodb.idx_gom_wf_task_notifications_delete_log_session_id on
    halodb.gom_wf_task_notifications_delete_log (
        session_id
    );

