-- liquibase formatted sql
-- changeset HALODB:1764329252838 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_delete_log_deleted_timestamp.sql:null:9c52029ead572bb292281a203b9a908b7ef755ff:create

create index halodb.idx_trend_batch_delete_log_deleted_timestamp on
    halodb.trend_batch_delete_log (
        deleted_timestamp
    );

