-- liquibase formatted sql
-- changeset HALODB:1764329211726 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_fsca_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_fsca_delete_log_deleted_by.sql:null:8868370a911a595b38c6c96c54f4f4cabde73444:create

create index halodb.idx_mir_mfr_ref_fsca_delete_log_deleted_by on
    halodb.mir_mfr_ref_fsca_delete_log (
        deleted_by
    );

