-- liquibase formatted sql
-- changeset HALODB:1764329148677 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_delete_log_deleted_timestamp.sql:null:59e5e6dceaaf45344836c9e3f77c1a1333342425:create

create index halodb.idx_gom_wf_tasks_delete_log_deleted_timestamp on
    halodb.gom_wf_tasks_delete_log (
        deleted_timestamp
    );

