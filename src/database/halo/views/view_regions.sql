create or replace force editionable view halo.view_regions (
    region,
    region_id
) as
    select
        lv_charval1 region,
        lv_numval1  region_id
    from
        gom_lv
    where
        lv_refid = 3;


-- sqlcl_snapshot {"hash":"af623d0b3922c1e4bce549442a29feaf8ae1619a","type":"VIEW","name":"VIEW_REGIONS","schemaName":"HALO","sxml":""}