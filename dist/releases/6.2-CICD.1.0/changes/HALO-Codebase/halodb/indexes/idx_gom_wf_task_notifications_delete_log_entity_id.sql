-- liquibase formatted sql
-- changeset HALODB:1764329148318 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_delete_log_entity_id.sql:null:605e53c38f9cf8334e0bf22008d0c2ebe25ea3bf:create

create index halodb.idx_gom_wf_task_notifications_delete_log_entity_id on
    halodb.gom_wf_task_notifications_delete_log (
        entity_id
    );

