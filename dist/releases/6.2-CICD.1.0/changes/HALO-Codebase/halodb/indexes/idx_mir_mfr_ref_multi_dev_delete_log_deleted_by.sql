-- liquibase formatted sql
-- changeset HALODB:1764329212029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_multi_dev_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_multi_dev_delete_log_deleted_by.sql:null:6ebc70ae6fa9059a75442bcf75146bba8cd9c112:create

create index halodb.idx_mir_mfr_ref_multi_dev_delete_log_deleted_by on
    halodb.mir_mfr_ref_multi_dev_delete_log (
        deleted_by
    );

