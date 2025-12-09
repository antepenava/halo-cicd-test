-- liquibase formatted sql
-- changeset HALODB:1764329135549 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_delete_log_deleted_timestamp.sql:null:c1993b4644d80a82bbde42df6d5be203bff2fbde:create

create index halodb.idx_gom_process_child_delete_log_deleted_timestamp on
    halodb.gom_process_child_delete_log (
        deleted_timestamp
    );

