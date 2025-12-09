-- liquibase formatted sql
-- changeset HALODB:1764329125594 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_delete_log_session_id.sql:null:8f563f5a2483d2c0defef8f6fc4d599cf8e4a91b:create

create index halodb.idx_gom_e2br3_g_k_7_r_delete_log_session_id on
    halodb.gom_e2br3_g_k_7_r_delete_log (
        session_id
    );

