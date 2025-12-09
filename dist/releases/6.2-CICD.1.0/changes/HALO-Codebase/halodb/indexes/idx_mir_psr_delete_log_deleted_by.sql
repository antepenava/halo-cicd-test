-- liquibase formatted sql
-- changeset HALODB:1764329214092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_delete_log_deleted_by.sql:null:81662467d88f0ed7db5cd252e1f2aae9703d9fd4:create

create index halodb.idx_mir_psr_delete_log_deleted_by on
    halodb.mir_psr_delete_log (
        deleted_by
    );

