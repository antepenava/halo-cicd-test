-- liquibase formatted sql
-- changeset HALODB:1764329249597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_delete_log_deleted_by.sql:null:88622a7a4f143509049a5b69fea8a6b79ca868d1:create

create index halodb.idx_psr_batch_delete_log_deleted_by on
    halodb.psr_batch_delete_log (
        deleted_by
    );

