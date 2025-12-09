-- liquibase formatted sql
-- changeset HALODB:1764329217127 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_trend_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_trend_delete_log_deleted_rowid.sql:null:8b775d2881283729fd027bbf613ec793e77b966b:create

create index halodb.idx_mir_trend_delete_log_deleted_rowid on
    halodb.mir_trend_delete_log (
        deleted_rowid
    );

