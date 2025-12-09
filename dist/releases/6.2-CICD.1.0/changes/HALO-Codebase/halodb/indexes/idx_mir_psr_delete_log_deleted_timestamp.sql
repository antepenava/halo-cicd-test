-- liquibase formatted sql
-- changeset HALODB:1764329214202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_delete_log_deleted_timestamp.sql:null:66835ebf2c88b654ed7fbd0f26dd74771aa15345:create

create index halodb.idx_mir_psr_delete_log_deleted_timestamp on
    halodb.mir_psr_delete_log (
        deleted_timestamp
    );

