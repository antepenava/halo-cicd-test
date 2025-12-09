create or replace force editionable view halodb.vw_mv_gom_page34_eu_licences (
    productfamily_id,
    license_no,
    regions,
    child_id
) as
    select
        src.productfamily_id,
        src.license_no,
        src.regions,
        src.child_id
    from
        halodb.mv_gom_page34_eu_licences src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a73d9401f64491e80428e68e8543da6b3f4a290c","type":"VIEW","name":"VW_MV_GOM_PAGE34_EU_LICENCES","schemaName":"HALODB","sxml":""}