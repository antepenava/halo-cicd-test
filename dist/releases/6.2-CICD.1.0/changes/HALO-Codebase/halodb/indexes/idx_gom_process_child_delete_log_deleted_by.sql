-- liquibase formatted sql
-- changeset HALODB:1764329135435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_delete_log_deleted_by.sql:null:61dc588e304ce4e775a7e5f0dcc162cd554837a9:create

create index halodb.idx_gom_process_child_delete_log_deleted_by on
    halodb.gom_process_child_delete_log (
        deleted_by
    );

