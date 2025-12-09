-- liquibase formatted sql
-- changeset HALODB:1764329212801 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_multi_dev_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_multi_dev_delete_log_deleted_by.sql:null:653ff8adcd546892a7c99fc590718f4b34a99718:create

create index halodb.idx_mir_nca_ref_multi_dev_delete_log_deleted_by on
    halodb.mir_nca_ref_multi_dev_delete_log (
        deleted_by
    );

