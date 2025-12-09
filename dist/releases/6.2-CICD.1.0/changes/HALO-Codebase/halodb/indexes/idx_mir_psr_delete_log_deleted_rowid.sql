-- liquibase formatted sql
-- changeset HALODB:1764329214148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_delete_log_deleted_rowid.sql:null:7ebdac4bd33fa8621fcee9ee201a2f67b92e6b3c:create

create index halodb.idx_mir_psr_delete_log_deleted_rowid on
    halodb.mir_psr_delete_log (
        deleted_rowid
    );

