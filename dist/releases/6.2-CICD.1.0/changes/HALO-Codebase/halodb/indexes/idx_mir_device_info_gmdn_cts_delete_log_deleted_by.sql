-- liquibase formatted sql
-- changeset HALODB:1764329208574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_delete_log_deleted_by.sql:null:976f4f62dc67a949e61bb777f57a61e11f655cbf:create

create index halodb.idx_mir_device_info_gmdn_cts_delete_log_deleted_by on
    halodb.mir_device_info_gmdn_cts_delete_log (
        deleted_by
    );

