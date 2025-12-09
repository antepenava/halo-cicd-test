-- liquibase formatted sql
-- changeset HALODB:1764329126600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_device_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_device_delete_log_deleted_by.sql:null:d0f0869f0a353a5aeaa3ebbd8186f68b2e3748c4:create

create index halodb.idx_gom_e2br3_g_k_device_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_device_delete_log (
        deleted_by
    );

