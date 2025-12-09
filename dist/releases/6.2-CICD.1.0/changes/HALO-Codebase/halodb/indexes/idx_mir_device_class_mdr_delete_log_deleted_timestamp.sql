-- liquibase formatted sql
-- changeset HALODB:1764329207351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_mdr_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_mdr_delete_log_deleted_timestamp.sql:null:55df6c8aef19d581dc818ead5328ef077cf60e83:create

create index halodb.idx_mir_device_class_mdr_delete_log_deleted_timestamp on
    halodb.mir_device_class_mdr_delete_log (
        deleted_timestamp
    );

