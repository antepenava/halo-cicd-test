create or replace force editionable view halo.view_product_license_numbers (
    license_number,
    product_id,
    tradename
) as
    select distinct
        license_number,
        product_id,
        tradename
    from
        view_gom_license
    where
        license_number is not null;


-- sqlcl_snapshot {"hash":"ff905a7279db9711ca4688d9cb88dde55ace120a","type":"VIEW","name":"VIEW_PRODUCT_LICENSE_NUMBERS","schemaName":"HALO","sxml":""}