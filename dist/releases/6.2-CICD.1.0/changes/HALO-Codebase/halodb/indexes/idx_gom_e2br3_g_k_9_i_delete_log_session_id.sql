-- liquibase formatted sql
-- changeset HALODB:1764329126084 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_delete_log_session_id.sql:null:53ed251215d544515ccd15c260c9ac55fd632172:create

create index halodb.idx_gom_e2br3_g_k_9_i_delete_log_session_id on
    halodb.gom_e2br3_g_k_9_i_delete_log (
        session_id
    );

