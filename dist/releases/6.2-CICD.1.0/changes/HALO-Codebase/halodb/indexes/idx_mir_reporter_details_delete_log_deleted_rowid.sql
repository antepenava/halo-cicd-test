-- liquibase formatted sql
-- changeset HALODB:1764329215253 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_reporter_details_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_reporter_details_delete_log_deleted_rowid.sql:null:fa4e15ce1ccfe21e15bf85bf62ed07f36594edca:create

create index halodb.idx_mir_reporter_details_delete_log_deleted_rowid on
    halodb.mir_reporter_details_delete_log (
        deleted_rowid
    );

