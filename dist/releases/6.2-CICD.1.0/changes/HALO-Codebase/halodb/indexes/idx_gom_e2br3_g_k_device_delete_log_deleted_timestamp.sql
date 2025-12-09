-- liquibase formatted sql
-- changeset HALODB:1764329126727 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_device_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_device_delete_log_deleted_timestamp.sql:null:238d228be5b7a7deab3ad34b2fd47a460935fee8:create

create index halodb.idx_gom_e2br3_g_k_device_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_device_delete_log (
        deleted_timestamp
    );

