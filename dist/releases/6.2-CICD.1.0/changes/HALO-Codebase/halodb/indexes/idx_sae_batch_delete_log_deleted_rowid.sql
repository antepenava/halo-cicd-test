-- liquibase formatted sql
-- changeset HALODB:1764329250734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_delete_log_deleted_rowid.sql:null:4b8af80e64180e02bc7797729dfd3bd6ad9c8881:create

create index halodb.idx_sae_batch_delete_log_deleted_rowid on
    halodb.sae_batch_delete_log (
        deleted_rowid
    );

