-- liquibase formatted sql
-- changeset HALODB:1764329209104 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_fsca_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_fsca_delete_log_deleted_by.sql:null:4977fc8b1eb82d08676bf22e5cbacef68648c462:create

create index halodb.idx_mir_eudamed_ref_fsca_delete_log_deleted_by on
    halodb.mir_eudamed_ref_fsca_delete_log (
        deleted_by
    );

