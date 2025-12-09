-- liquibase formatted sql
-- changeset HALODB:1764329131634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_temp_audit_entity_id.sql:null:49ee1f9cefb4566c06c79e1642fc7473a7a016b7:create

create index halodb.idx_gom_lv_metadata_temp_audit_entity_id on
    halodb.gom_lv_metadata_temp_audit (
        entity_id
    );

