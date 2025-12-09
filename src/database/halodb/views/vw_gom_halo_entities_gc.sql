create or replace force editionable view halodb.vw_gom_halo_entities_gc (
    entity_id,
    entity_name,
    created_date,
    nullified_date,
    last_modified_date
) as
    select
        e.entity_id,
        e.entity_name,
        e.created_date,
        e.nullified_date,
        e.last_modified_date
    from
        halodb.gom_halo_entities e
    where
        ( e.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
        or ( sys_context('halo_ctx', 'HALO_ENTITY_ID') = 1 );


-- sqlcl_snapshot {"hash":"50193bbdbaab949f3c514e9d13513a357b276e3a","type":"VIEW","name":"VW_GOM_HALO_ENTITIES_GC","schemaName":"HALODB","sxml":""}