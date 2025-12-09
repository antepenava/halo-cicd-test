-- liquibase formatted sql
-- changeset HALODB:1764329211462 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_delete_log_deleted_rowid.sql:null:a275a3066e397b4594c9c0db4465f94b6b920642:create

create index halodb.idx_mir_mfr_investigation_delete_log_deleted_rowid on
    halodb.mir_mfr_investigation_delete_log (
        deleted_rowid
    );

