-- liquibase formatted sql
-- changeset HALODB:1764329137800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_entity_id.sql:null:1776abb27be8e04fc68cf97ed161bb6b18c20baf:create

create index halodb.idx_gom_process_master_x_product_entity_id on
    halodb.gom_process_master_x_product (
        entity_id
    );

