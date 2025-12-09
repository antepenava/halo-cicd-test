-- liquibase formatted sql
-- changeset HALODB:1764329217189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_trend_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_trend_delete_log_deleted_timestamp.sql:null:df88693caa1a48a9a33f6a33531b52d479b32f50:create

create index halodb.idx_mir_trend_delete_log_deleted_timestamp on
    halodb.mir_trend_delete_log (
        deleted_timestamp
    );

