-- liquibase formatted sql
-- changeset HALODB:1764329124688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_delete_log_session_id.sql:null:20c5d8082b73b76dc82b431c76b857f4f64feb45:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_delete_log_session_id on
    halodb.gom_e2br3_g_k_2_3_r_delete_log (
        session_id
    );

