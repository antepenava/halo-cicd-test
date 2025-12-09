-- liquibase formatted sql
-- changeset HALODB:1764329139740 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_delete_log_entity_id.sql:null:98d3c0182917bc92dd39c7b5399f4021acee382e:create

create index halodb.idx_gom_risk_x_rmm_delete_log_entity_id on
    halodb.gom_risk_x_rmm_delete_log (
        entity_id
    );

