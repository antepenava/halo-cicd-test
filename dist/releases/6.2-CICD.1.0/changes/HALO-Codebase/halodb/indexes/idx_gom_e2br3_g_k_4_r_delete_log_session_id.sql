-- liquibase formatted sql
-- changeset HALODB:1764329125140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_delete_log_session_id.sql:null:5999ae2b908884739e5aff93459a5400ab8ac09b:create

create index halodb.idx_gom_e2br3_g_k_4_r_delete_log_session_id on
    halodb.gom_e2br3_g_k_4_r_delete_log (
        session_id
    );

