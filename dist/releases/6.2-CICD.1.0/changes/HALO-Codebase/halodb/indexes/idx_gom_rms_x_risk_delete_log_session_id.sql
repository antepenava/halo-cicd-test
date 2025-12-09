-- liquibase formatted sql
-- changeset HALODB:1764329141984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_delete_log_session_id.sql:null:c428ee5d2172575dae03842ee9bb965b7f461575:create

create index halodb.idx_gom_rms_x_risk_delete_log_session_id on
    halodb.gom_rms_x_risk_delete_log (
        session_id
    );

