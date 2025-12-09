-- liquibase formatted sql
-- changeset HALO:1764329071911 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_products.sql
-- sqlcl_snapshot src/database/halo/views/view_products.sql:null:45a75f207cf4d8bc0423e1228f07d8a376cc1f97:create

create or replace force editionable view halo.view_products (
    product_id,
    product,
    revision
) as
    select
        master_id    product_id,
        master_title product,
        revision
    from
        gom_process_master
    where
            master_wf_id = 721 -- products
        and master_deactivated = 0
        and current_revision = 1;

