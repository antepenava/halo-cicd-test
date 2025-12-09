create or replace force editionable view halodb.vw_gmdnct_x_collection (
    collection_id,
    collection_revision,
    gmdn_ct_code,
    last_modified_date
) as
    select
        collection_id,
        collection_revision,
        gmdn_ct_code,
        last_modified_date
    from
        halodb.gmdnct_x_collection src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"2c6bc784bd31e8ed4370127f53a64bd5e4b45e87","type":"VIEW","name":"VW_GMDNCT_X_COLLECTION","schemaName":"HALODB","sxml":""}