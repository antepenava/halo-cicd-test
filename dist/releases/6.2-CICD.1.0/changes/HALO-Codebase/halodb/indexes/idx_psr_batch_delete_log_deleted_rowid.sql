-- liquibase formatted sql
-- changeset HALODB:1764329249688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_delete_log_deleted_rowid.sql:null:76a99fb2453913162cdee11068424de59e14f3da:create

create index halodb.idx_psr_batch_delete_log_deleted_rowid on
    halodb.psr_batch_delete_log (
        deleted_rowid
    );

