-- liquibase formatted sql
-- changeset HALODB:1764329208023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_distrib_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_distrib_delete_log_deleted_by.sql:null:de866e998c29397d3ce8b0f9bf20bb0369b834c0:create

create index halodb.idx_mir_device_info_distrib_delete_log_deleted_by on
    halodb.mir_device_info_distrib_delete_log (
        deleted_by
    );

