-- liquibase formatted sql
-- changeset HALODB:1764329209166 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_fsca_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_fsca_delete_log_deleted_rowid.sql:null:64052914d63b2445725d7d8c79d27909e823df88:create

create index halodb.idx_mir_eudamed_ref_fsca_delete_log_deleted_rowid on
    halodb.mir_eudamed_ref_fsca_delete_log (
        deleted_rowid
    );

