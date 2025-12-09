-- liquibase formatted sql
-- changeset HALODB:1764329147744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_delete_log_deleted_rowid.sql:null:8c8ef0dd7c92c176f08878f1f16c9ce55b4b5b65:create

create index halodb.idx_gom_wf_task_actions_delete_log_deleted_rowid on
    halodb.gom_wf_task_actions_delete_log (
        deleted_rowid
    );

