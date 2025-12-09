create or replace force editionable view halodb.vw_gom_system_baseline (
    gom_system_baseline_id,
    area,
    item,
    md5,
    baseline,
    timestamp,
    entity_id
) as
    select
        src.gom_system_baseline_id,
        src.area,
        src.item,
        src.md5,
        src.baseline,
        src.timestamp,
        src.entity_id
    from
        halodb.gom_system_baseline src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"af35b1b8fe38a94750ffbcce94f6dfbb16023ba7","type":"VIEW","name":"VW_GOM_SYSTEM_BASELINE","schemaName":"HALODB","sxml":""}