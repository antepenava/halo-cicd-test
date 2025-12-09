-- liquibase formatted sql
-- changeset HALODB:1764329252775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_delete_log_deleted_rowid.sql:null:73d18dcf6b00ba3777da3c9e1d6f66d6bb3ba377:create

create index halodb.idx_trend_batch_delete_log_deleted_rowid on
    halodb.trend_batch_delete_log (
        deleted_rowid
    );

