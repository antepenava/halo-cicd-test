-- liquibase formatted sql
-- changeset HALODB:1764329209539 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_multi_dev_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_multi_dev_delete_log_deleted_rowid.sql:null:a39e5bac6730d6fb9e1ac98d0cde10023c7170df:create

create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_deleted_rowid on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        deleted_rowid
    );

