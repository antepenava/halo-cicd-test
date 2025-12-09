create or replace force editionable view halodb.vw_map_who_unit (
    who_unit_id,
    gom_lv_numval1
) as
    select
        who_unit_id,
        gom_lv_numval1
    from
        halodb.map_who_unit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"99f6b2040121560cbe8a289f7cbc3f280d1ecb8a","type":"VIEW","name":"VW_MAP_WHO_UNIT","schemaName":"HALODB","sxml":""}