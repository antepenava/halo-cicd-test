-- liquibase formatted sql
-- changeset HALODB:1764329207286 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_mdr_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_mdr_delete_log_deleted_rowid.sql:null:43fdb4b9e2da6cbf1e48b74b0dda20c48940896d:create

create index halodb.idx_mir_device_class_mdr_delete_log_deleted_rowid on
    halodb.mir_device_class_mdr_delete_log (
        deleted_rowid
    );

