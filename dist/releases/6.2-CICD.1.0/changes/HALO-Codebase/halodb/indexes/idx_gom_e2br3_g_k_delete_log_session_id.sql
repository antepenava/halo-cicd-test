-- liquibase formatted sql
-- changeset HALODB:1764329126537 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_delete_log_session_id.sql:null:9a998490152addc99e525cc36a869ddf0ba7f7ed:create

create index halodb.idx_gom_e2br3_g_k_delete_log_session_id on
    halodb.gom_e2br3_g_k_delete_log (
        session_id
    );

