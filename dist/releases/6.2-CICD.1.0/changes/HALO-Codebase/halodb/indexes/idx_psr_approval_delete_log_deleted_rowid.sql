-- liquibase formatted sql
-- changeset HALODB:1764329249110 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_delete_log_deleted_rowid.sql:null:bd72377f4a8b55186733adeb70694b732d9eded1:create

create index halodb.idx_psr_approval_delete_log_deleted_rowid on
    halodb.psr_approval_delete_log (
        deleted_rowid
    );

