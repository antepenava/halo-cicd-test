-- liquibase formatted sql
-- changeset HALODB:1764329126930 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_device_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_device_delete_log_session_id.sql:null:c260b5f526a1b2df830c3f0993a51396743c44fa:create

create index halodb.idx_gom_e2br3_g_k_device_delete_log_session_id on
    halodb.gom_e2br3_g_k_device_delete_log (
        session_id
    );

