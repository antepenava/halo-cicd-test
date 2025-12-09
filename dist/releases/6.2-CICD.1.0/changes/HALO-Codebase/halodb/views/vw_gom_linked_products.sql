-- liquibase formatted sql
-- changeset HALODB:1764329899973 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_linked_products.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_linked_products.sql:null:a3f573d5b4a7114aac36dec6228105688a98ff1f:create

create or replace force editionable view halodb.vw_gom_linked_products (
    linked_product_id,
    linked_master_id,
    linked_revision,
    prod_code,
    indication_name,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        src.linked_product_id,
        src.linked_master_id,
        src.linked_revision,
        src.prod_code,
        src.indication_name,
        src.created_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_linked_products src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

