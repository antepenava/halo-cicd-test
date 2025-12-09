-- liquibase formatted sql
-- changeset HALODB:1764329147919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_delete_log_session_id.sql:null:6beacf40e847147ff0a322730b7f37b9e476f43c:create

create index halodb.idx_gom_wf_task_actions_delete_log_session_id on
    halodb.gom_wf_task_actions_delete_log (
        session_id
    );

