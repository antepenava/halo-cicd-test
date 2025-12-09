-- liquibase formatted sql
-- changeset HALODB:1764329141636 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_entity_id.sql:null:2744f3228559fcfce8b15b92249a3ca97cfc4c09:create

create index halodb.idx_gom_rms_x_product_entity_id on
    halodb.gom_rms_x_product (
        entity_id
    );

