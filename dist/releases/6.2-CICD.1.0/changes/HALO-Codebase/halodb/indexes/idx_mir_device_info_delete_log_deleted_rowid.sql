-- liquibase formatted sql
-- changeset HALODB:1764329207684 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_delete_log_deleted_rowid.sql:null:016cafc5cfbf3914571c8a68674272fc7298d4da:create

create index halodb.idx_mir_device_info_delete_log_deleted_rowid on
    halodb.mir_device_info_delete_log (
        deleted_rowid
    );

