-- liquibase formatted sql
-- changeset HALODB:1764329141928 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_delete_log_entity_id.sql:null:050a70ab428abafef170d482f14316339d21c9dc:create

create index halodb.idx_gom_rms_x_risk_delete_log_entity_id on
    halodb.gom_rms_x_risk_delete_log (
        entity_id
    );

