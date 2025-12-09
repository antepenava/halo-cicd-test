-- liquibase formatted sql
-- changeset HALODB:1764329148562 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_delete_log_deleted_by.sql:null:efda533c52c72538f7b3e6f1a33951ddc3c4cffd:create

create index halodb.idx_gom_wf_tasks_delete_log_deleted_by on
    halodb.gom_wf_tasks_delete_log (
        deleted_by
    );

