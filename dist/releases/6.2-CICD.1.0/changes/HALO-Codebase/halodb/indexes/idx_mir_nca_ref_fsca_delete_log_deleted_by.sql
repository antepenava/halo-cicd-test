-- liquibase formatted sql
-- changeset HALODB:1764329212465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_fsca_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_fsca_delete_log_deleted_by.sql:null:1cc4924a943a951e5c143d970986fb34bf4fc844:create

create index halodb.idx_mir_nca_ref_fsca_delete_log_deleted_by on
    halodb.mir_nca_ref_fsca_delete_log (
        deleted_by
    );

