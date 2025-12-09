-- liquibase formatted sql
-- changeset HALODB:1764329249050 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_delete_log_deleted_by.sql:null:e6cda28be49202c64873e71c1f8145c4dab02fa5:create

create index halodb.idx_psr_approval_delete_log_deleted_by on
    halodb.psr_approval_delete_log (
        deleted_by
    );

