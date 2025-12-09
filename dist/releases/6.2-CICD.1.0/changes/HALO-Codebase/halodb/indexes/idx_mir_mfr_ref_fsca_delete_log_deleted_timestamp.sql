-- liquibase formatted sql
-- changeset HALODB:1764329211826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_fsca_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_fsca_delete_log_deleted_timestamp.sql:null:a593baf5c267a5ed2ae2bc2abb9e425efc21ccc1:create

create index halodb.idx_mir_mfr_ref_fsca_delete_log_deleted_timestamp on
    halodb.mir_mfr_ref_fsca_delete_log (
        deleted_timestamp
    );

