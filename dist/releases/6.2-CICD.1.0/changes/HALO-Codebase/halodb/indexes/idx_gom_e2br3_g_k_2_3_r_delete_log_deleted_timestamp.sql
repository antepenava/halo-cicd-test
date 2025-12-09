-- liquibase formatted sql
-- changeset HALODB:1764329124556 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_timestamp.sql:null:40741c5f3a51a8acbaa6bf53594e1cfce9f00ae9:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_2_3_r_delete_log (
        deleted_timestamp
    );

