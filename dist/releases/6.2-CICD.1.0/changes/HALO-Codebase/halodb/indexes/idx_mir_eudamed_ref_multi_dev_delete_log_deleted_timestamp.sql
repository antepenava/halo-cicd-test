-- liquibase formatted sql
-- changeset HALODB:1764329209599 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_multi_dev_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_multi_dev_delete_log_deleted_timestamp.sql:null:69eb736af7befe529c50f3b1cc3d9b909095706a:create

create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_deleted_timestamp on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        deleted_timestamp
    );

