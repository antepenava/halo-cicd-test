-- liquibase formatted sql
-- changeset HALODB:1764329212582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_fsca_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_fsca_delete_log_deleted_timestamp.sql:null:47bfc1e13f9375695ae34968060cb69cadf49250:create

create index halodb.idx_mir_nca_ref_fsca_delete_log_deleted_timestamp on
    halodb.mir_nca_ref_fsca_delete_log (
        deleted_timestamp
    );

