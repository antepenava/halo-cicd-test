-- liquibase formatted sql
-- changeset HALODB:1764329147863 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_delete_log_entity_id.sql:null:ed9abdc368fb04c3d4c1a3306f2f4d5c6dc43b24:create

create index halodb.idx_gom_wf_task_actions_delete_log_entity_id on
    halodb.gom_wf_task_actions_delete_log (
        entity_id
    );

