-- liquibase formatted sql
-- changeset HALODB:1764329212525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_fsca_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_fsca_delete_log_deleted_rowid.sql:null:8f5ad15259ce68942a1abc6dd8ce50623e3bf2ef:create

create index halodb.idx_mir_nca_ref_fsca_delete_log_deleted_rowid on
    halodb.mir_nca_ref_fsca_delete_log (
        deleted_rowid
    );

