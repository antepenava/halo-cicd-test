-- liquibase formatted sql
-- changeset HALODB:1764329209893 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_fsca_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_fsca_delete_log_deleted_timestamp.sql:null:a119781c40055b8403b7fb019e0f780a8d752b5c:create

create index halodb.idx_mir_fsca_delete_log_deleted_timestamp on
    halodb.mir_fsca_delete_log (
        deleted_timestamp
    );

