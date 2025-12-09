-- liquibase formatted sql
-- changeset HALODB:1764329207746 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_delete_log_deleted_timestamp.sql:null:9c53d67647fc6f51ac5d6821961ed69ca8a994ad:create

create index halodb.idx_mir_device_info_delete_log_deleted_timestamp on
    halodb.mir_device_info_delete_log (
        deleted_timestamp
    );

