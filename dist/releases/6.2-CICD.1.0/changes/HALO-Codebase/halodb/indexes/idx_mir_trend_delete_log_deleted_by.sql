-- liquibase formatted sql
-- changeset HALODB:1764329217064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_trend_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_trend_delete_log_deleted_by.sql:null:cce74e9a770560ff7ad878d8137120d0cf798b19:create

create index halodb.idx_mir_trend_delete_log_deleted_by on
    halodb.mir_trend_delete_log (
        deleted_by
    );

