-- liquibase formatted sql
-- changeset HALODB:1764329250812 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_delete_log_deleted_timestamp.sql:null:b684db2e55e27781210a0130cc5bc42e44db7e43:create

create index halodb.idx_sae_batch_delete_log_deleted_timestamp on
    halodb.sae_batch_delete_log (
        deleted_timestamp
    );

