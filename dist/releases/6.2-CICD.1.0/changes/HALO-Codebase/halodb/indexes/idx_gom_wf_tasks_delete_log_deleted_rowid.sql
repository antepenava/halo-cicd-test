-- liquibase formatted sql
-- changeset HALODB:1764329148614 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_delete_log_deleted_rowid.sql:null:5f073a45c82d539a1f5e2cfb05b4d5f83dff20ba:create

create index halodb.idx_gom_wf_tasks_delete_log_deleted_rowid on
    halodb.gom_wf_tasks_delete_log (
        deleted_rowid
    );

