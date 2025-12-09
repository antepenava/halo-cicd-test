-- liquibase formatted sql
-- changeset HALODB:1764329126862 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_device_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_device_delete_log_pk.sql:null:19076e5188f70d859f533eed82cb073cf378c2ed:create

create index halodb.idx_gom_e2br3_g_k_device_delete_log_pk on
    halodb.gom_e2br3_g_k_device_delete_log (
        gom_e2br3_g_k_device_id
    );

