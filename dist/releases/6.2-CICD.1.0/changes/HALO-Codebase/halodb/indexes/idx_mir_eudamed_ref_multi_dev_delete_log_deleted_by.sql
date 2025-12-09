-- liquibase formatted sql
-- changeset HALODB:1764329209473 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_multi_dev_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_multi_dev_delete_log_deleted_by.sql:null:dfedd4c15537898de81bd7dd906ac41f806a5f4c:create

create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_deleted_by on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        deleted_by
    );

