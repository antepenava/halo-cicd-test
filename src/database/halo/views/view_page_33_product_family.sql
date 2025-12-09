create or replace force editionable view halo.view_page_33_product_family (
    key_ingredient,
    substance_information,
    master_id,
    revision,
    current_revision,
    unique_id
) as
    select
        child_char4000_1       as key_ingredient,
        child_char4000_2       as substance_information,
        child_id               as master_id,
        child_revision         as revision,
        child_current_revision as current_revision,
        child_unique_id        as unique_id
    from
        gom_process_child
    where
            child_current_revision = 1
        and page_id = 33
/* Obs: legacy view! */;


-- sqlcl_snapshot {"hash":"3ef74da8e5227416f0b1ba489d8671d219c956fb","type":"VIEW","name":"VIEW_PAGE_33_PRODUCT_FAMILY","schemaName":"HALO","sxml":""}