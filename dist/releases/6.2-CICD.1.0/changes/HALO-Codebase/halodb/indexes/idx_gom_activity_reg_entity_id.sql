-- liquibase formatted sql
-- changeset HALODB:1764329107540 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_entity_id.sql:null:b2a940aa5d8f4e9dcbf4d9ba5b35f22ed967330e:create

create index halodb.idx_gom_activity_reg_entity_id on
    halodb.gom_activity_reg (
        entity_id
    );

