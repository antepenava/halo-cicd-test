-- liquibase formatted sql
-- changeset HALODB:1764329208715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_delete_log_deleted_timestamp.sql:null:f7a215a4df14d0b8b69fbc299ffbb4b9c2702996:create

create index halodb.idx_mir_device_info_gmdn_cts_delete_log_deleted_timestamp on
    halodb.mir_device_info_gmdn_cts_delete_log (
        deleted_timestamp
    );

