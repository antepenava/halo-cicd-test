create or replace force editionable view halodb.vw_gmdn_x_collection (
    gmdn_x_collection_id,
    collection_id,
    collection_revision,
    gmdn_code,
    last_modified_date
) as
    select
        src.gmdn_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.gmdn_code,
        src.last_modified_date
    from
        halodb.gmdn_x_collection src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7effdf416d724c6b43cb0bd74cbcd3bc1ab8738e","type":"VIEW","name":"VW_GMDN_X_COLLECTION","schemaName":"HALODB","sxml":""}