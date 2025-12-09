create or replace force editionable view halodb.vw_sg (
    id,
    status
) as
    select
        src.id,
        src.status
    from
        halodb.sg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"55945dc3ccb6faf0e6a704954ca2f90e56108b59","type":"VIEW","name":"VW_SG","schemaName":"HALODB","sxml":""}