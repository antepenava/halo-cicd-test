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


-- sqlcl_snapshot {"hash":"45a75f207cf4d8bc0423e1228f07d8a376cc1f97","type":"VIEW","name":"VIEW_PRODUCTS","schemaName":"HALO","sxml":""}