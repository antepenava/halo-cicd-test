-- liquibase formatted sql
-- changeset HALODB:1764329140234 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_delete_log_session_id.sql:null:bc8c8a3087d1631c127e8e1bba28dbd529db5dfa:create

create index halodb.idx_gom_rmd_x_risk_delete_log_session_id on
    halodb.gom_rmd_x_risk_delete_log (
        session_id
    );

