-- liquibase formatted sql
-- changeset HALODB:1764329147682 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_delete_log_deleted_by.sql:null:3bbdb9f859cb1eea81a3eb0dac854d0c4a76fe1d:create

create index halodb.idx_gom_wf_task_actions_delete_log_deleted_by on
    halodb.gom_wf_task_actions_delete_log (
        deleted_by
    );

