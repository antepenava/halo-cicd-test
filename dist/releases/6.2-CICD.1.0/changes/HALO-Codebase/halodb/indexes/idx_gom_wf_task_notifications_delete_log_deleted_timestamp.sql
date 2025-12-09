-- liquibase formatted sql
-- changeset HALODB:1764329148260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_delete_log_deleted_timestamp.sql:null:236cd0ec8b41e964cddcfb8a04add8d73ebb0887:create

create index halodb.idx_gom_wf_task_notifications_delete_log_deleted_timestamp on
    halodb.gom_wf_task_notifications_delete_log (
        deleted_timestamp
    );

