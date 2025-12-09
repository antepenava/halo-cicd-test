create or replace force editionable view halodb.vw_gom_blobs (
    id,
    attachment,
    filename,
    report_id,
    base64,
    processed,
    processed_date,
    entity_id
) as
    select
        id,
        attachment,
        filename,
        report_id,
        base64,
        processed,
        processed_date,
        src.entity_id
    from
        halodb.gom_blobs src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"90076dfab74dded9221281f6c2f4676811a79cca","type":"VIEW","name":"VW_GOM_BLOBS","schemaName":"HALODB","sxml":""}