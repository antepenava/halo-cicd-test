-- liquibase formatted sql
-- changeset HALODB:1764329249785 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_delete_log_deleted_timestamp.sql:null:e77fd004c94430dda9b8ecbd00ed30e34ba79dd0:create

create index halodb.idx_psr_batch_delete_log_deleted_timestamp on
    halodb.psr_batch_delete_log (
        deleted_timestamp
    );

