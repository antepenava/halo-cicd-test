-- liquibase formatted sql
-- changeset HALODB:1764329249176 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_delete_log_deleted_timestamp.sql:null:9f3b66090894c4cb0eee753ad944eded816e8d0d:create

create index halodb.idx_psr_approval_delete_log_deleted_timestamp on
    halodb.psr_approval_delete_log (
        deleted_timestamp
    );

