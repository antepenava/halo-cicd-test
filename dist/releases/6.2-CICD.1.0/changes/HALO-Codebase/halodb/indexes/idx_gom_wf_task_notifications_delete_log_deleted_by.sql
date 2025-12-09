-- liquibase formatted sql
-- changeset HALODB:1764329148141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_delete_log_deleted_by.sql:null:5b79422f0cbfb3a13161d8f9a27bdce92d64c271:create

create index halodb.idx_gom_wf_task_notifications_delete_log_deleted_by on
    halodb.gom_wf_task_notifications_delete_log (
        deleted_by
    );

