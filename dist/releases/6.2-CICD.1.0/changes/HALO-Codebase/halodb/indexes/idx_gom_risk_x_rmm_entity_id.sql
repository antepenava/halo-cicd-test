-- liquibase formatted sql
-- changeset HALODB:1764329139857 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_entity_id.sql:null:e25411dd0529410c5be1f5f6f4389594c5e089d1:create

create index halodb.idx_gom_risk_x_rmm_entity_id on
    halodb.gom_risk_x_rmm (
        entity_id
    );

