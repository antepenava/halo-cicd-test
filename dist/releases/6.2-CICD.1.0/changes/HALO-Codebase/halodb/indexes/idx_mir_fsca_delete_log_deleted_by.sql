-- liquibase formatted sql
-- changeset HALODB:1764329209796 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_fsca_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_fsca_delete_log_deleted_by.sql:null:e86c76ab2bc3009fab02a364e9c931d8a0abde12:create

create index halodb.idx_mir_fsca_delete_log_deleted_by on
    halodb.mir_fsca_delete_log (
        deleted_by
    );

