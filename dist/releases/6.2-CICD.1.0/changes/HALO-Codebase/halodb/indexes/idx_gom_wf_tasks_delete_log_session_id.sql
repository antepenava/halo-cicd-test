-- liquibase formatted sql
-- changeset HALODB:1764329148789 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_delete_log_session_id.sql:null:014b19aa6f60f29a4aba9c0dd217f1902e51e1f3:create

create index halodb.idx_gom_wf_tasks_delete_log_session_id on
    halodb.gom_wf_tasks_delete_log (
        session_id
    );

