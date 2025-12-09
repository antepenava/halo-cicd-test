-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329962505 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_linked_products.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_linked_products.sql:null:fde11aca7f34ce709f81bb6cbdee1f5354b3f553:create

create or replace force editionable view interface_datamart.vw_gom_linked_products (
    gom_linked_products_id,
    linked_master_id,
    linked_revision,
    prod_code,
    indication_name,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.linked_product_id as gom_linked_products_id,
        src.linked_master_id,
        src.linked_revision,
        src.prod_code,
        src.indication_name,
        src.created_date,
        src.last_modified_date,
        src.rowid             as source_rowid
    from
        halodb.vw_gom_linked_products src;

