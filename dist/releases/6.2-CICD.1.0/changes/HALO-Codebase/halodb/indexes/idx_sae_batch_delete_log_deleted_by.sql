-- liquibase formatted sql
-- changeset HALODB:1764329250658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_delete_log_deleted_by.sql:null:e86f36b3fa8ecb524ed38fa5ccf9cf179c5e412d:create

create index halodb.idx_sae_batch_delete_log_deleted_by on
    halodb.sae_batch_delete_log (
        deleted_by
    );

