-- liquibase formatted sql
-- changeset HALODB:1764329137930 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_temp_audit_entity_id.sql:null:93e3ba6daef4dde06d16dad713f83267ca1d8269:create

create index halodb.idx_gom_process_master_x_product_temp_audit_entity_id on
    halodb.gom_process_master_x_product_temp_audit (
        entity_id
    );

