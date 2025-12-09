-- liquibase formatted sql
-- changeset HALODB:1764329252713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_delete_log_deleted_by.sql:null:8e440b6c8fc4c2650b08aabfb873459c72e93458:create

create index halodb.idx_trend_batch_delete_log_deleted_by on
    halodb.trend_batch_delete_log (
        deleted_by
    );

