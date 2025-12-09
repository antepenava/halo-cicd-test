-- liquibase formatted sql
-- changeset HALODB:1764329207619 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_delete_log_deleted_by.sql:null:cd4d10564c190fc57e81f8f35d705983a61f04ee:create

create index halodb.idx_mir_device_info_delete_log_deleted_by on
    halodb.mir_device_info_delete_log (
        deleted_by
    );

