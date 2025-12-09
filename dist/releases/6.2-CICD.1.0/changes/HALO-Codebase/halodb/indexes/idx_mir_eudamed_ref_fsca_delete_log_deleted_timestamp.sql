-- liquibase formatted sql
-- changeset HALODB:1764329209233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_fsca_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_fsca_delete_log_deleted_timestamp.sql:null:6ae339cb48d6a798c1dac7d416cebd757482f6b2:create

create index halodb.idx_mir_eudamed_ref_fsca_delete_log_deleted_timestamp on
    halodb.mir_eudamed_ref_fsca_delete_log (
        deleted_timestamp
    );

