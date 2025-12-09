-- liquibase formatted sql
-- changeset HALODB:1764329147798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_delete_log_deleted_timestamp.sql:null:1e25b92814de6cbbecc31b8cbfa933a4957f7552:create

create index halodb.idx_gom_wf_task_actions_delete_log_deleted_timestamp on
    halodb.gom_wf_task_actions_delete_log (
        deleted_timestamp
    );

