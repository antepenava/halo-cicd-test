create or replace force editionable view halo.view_product_families (
    family_id,
    family,
    revision
) as
    select
        gmfam.master_id family_id,
        gmfam.master_title,
        gmfam.revision
    from
        gom_process_master gmfam
    where
            gmfam.current_revision = 1
        and nvl(gmfam.master_deactivated, 0) = 0
        and gmfam.master_wf_id = 841;


-- sqlcl_snapshot {"hash":"54f2cd9f26a3b227f6bc7b350bcb9fd57b1f816a","type":"VIEW","name":"VIEW_PRODUCT_FAMILIES","schemaName":"HALO","sxml":""}