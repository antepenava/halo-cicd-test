-- liquibase formatted sql
-- changeset HALODB:1764329209844 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_fsca_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_fsca_delete_log_deleted_rowid.sql:null:8a91dbbd9cdd7c901ba4dc6828c8bdb3476f8179:create

create index halodb.idx_mir_fsca_delete_log_deleted_rowid on
    halodb.mir_fsca_delete_log (
        deleted_rowid
    );

