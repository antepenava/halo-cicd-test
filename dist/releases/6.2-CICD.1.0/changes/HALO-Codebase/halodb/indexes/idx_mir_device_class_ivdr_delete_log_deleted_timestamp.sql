-- liquibase formatted sql
-- changeset HALODB:1764329206966 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_ivdr_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_ivdr_delete_log_deleted_timestamp.sql:null:03a135a52ff64e9b9596eb403770d9a0e975c7ca:create

create index halodb.idx_mir_device_class_ivdr_delete_log_deleted_timestamp on
    halodb.mir_device_class_ivdr_delete_log (
        deleted_timestamp
    );

