-- liquibase formatted sql
-- changeset HALODB:1764329131827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_temp_audit_entity_id.sql:null:36f827e69a67620fd8ae09e3f9acdf47c5b022ab:create

create index halodb.idx_gom_lv_temp_audit_entity_id on
    halodb.gom_lv_temp_audit (
        entity_id
    );

