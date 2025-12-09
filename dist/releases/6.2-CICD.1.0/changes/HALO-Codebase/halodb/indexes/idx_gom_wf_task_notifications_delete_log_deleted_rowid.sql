-- liquibase formatted sql
-- changeset HALODB:1764329148196 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_delete_log_deleted_rowid.sql:null:20b56c4dc8cbaeca186617fe63e487db7000926f:create

create index halodb.idx_gom_wf_task_notifications_delete_log_deleted_rowid on
    halodb.gom_wf_task_notifications_delete_log (
        deleted_rowid
    );

