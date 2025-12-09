create or replace force editionable view halodb.vw_imdrf_map_fda (
    imdrf_code,
    fda_code,
    ncit_code,
    created_date,
    modified_date,
    nullified_date,
    last_modified_date
) as
    select
        imdrf_code,
        fda_code,
        ncit_code,
        created_date,
        modified_date,
        nullified_date,
        last_modified_date
    from
        halodb.imdrf_map_fda src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"6064dc8f6a4a54188b4b5a125212a0b94330f28d","type":"VIEW","name":"VW_IMDRF_MAP_FDA","schemaName":"HALODB","sxml":""}