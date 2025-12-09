-- liquibase formatted sql
-- changeset HALODB:1764329139796 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_delete_log_session_id.sql:null:0f92d95c10d3e60578e1acd0a22f5f3a7f05947d:create

create index halodb.idx_gom_risk_x_rmm_delete_log_session_id on
    halodb.gom_risk_x_rmm_delete_log (
        session_id
    );

