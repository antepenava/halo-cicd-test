create or replace force editionable view halodb.vw_record_series (
    series_id,
    delete_time,
    deleted,
    master_id,
    create_time,
    comments,
    status_id,
    category_id
) as
    select
        series_id,
        delete_time,
        deleted,
        master_id,
        create_time,
        comments,
        status_id,
        category_id
    from
        halodb.record_series
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"ce90c4e1646b05fb869c9daa3c31b2acdf55a38e","type":"VIEW","name":"VW_RECORD_SERIES","schemaName":"HALODB","sxml":""}