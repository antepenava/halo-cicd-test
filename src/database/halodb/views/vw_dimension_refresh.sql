create or replace force editionable view halodb.vw_dimension_refresh (
    master_id,
    revision,
    entity_id,
    master_coreprocess
) as
    select
        src.master_id,
        src.revision,
        src.entity_id,
        src.master_coreprocess
    from
        halodb.dimension_refresh src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"125b38eb42c3ce4b23c38c9fd3b6da0091d31701","type":"VIEW","name":"VW_DIMENSION_REFRESH","schemaName":"HALODB","sxml":""}