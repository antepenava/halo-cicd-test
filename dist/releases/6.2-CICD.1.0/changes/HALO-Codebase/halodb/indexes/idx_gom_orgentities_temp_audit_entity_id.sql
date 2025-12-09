-- liquibase formatted sql
-- changeset HALODB:1764329134413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_temp_audit_entity_id.sql:null:de0ed4d5fe1e62000502ce7ec89c2f38e343a064:create

create index halodb.idx_gom_orgentities_temp_audit_entity_id on
    halodb.gom_orgentities_temp_audit (
        entity_id
    );

