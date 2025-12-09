-- liquibase formatted sql
-- changeset HALODB:1764329142043 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_entity_id.sql:null:87702c14bdce70c0b76acc0cb84ba56c1dd2b3c2:create

create index halodb.idx_gom_rms_x_risk_entity_id on
    halodb.gom_rms_x_risk (
        entity_id
    );

