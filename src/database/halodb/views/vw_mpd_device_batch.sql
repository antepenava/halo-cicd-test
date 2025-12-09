create or replace force editionable view halodb.vw_mpd_device_batch (
    mpd_device_id,
    batch_num,
    expiration_date,
    sender_local_code,
    mpd_device_batch_id,
    last_modified_date
) as
    select
        mpd_device_id,
        batch_num,
        expiration_date,
        sender_local_code,
        mpd_device_batch_id,
        last_modified_date
    from
        halodb.mpd_device_batch
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"111dea1c2c567935ffa4a1df4f27496c6256a897","type":"VIEW","name":"VW_MPD_DEVICE_BATCH","schemaName":"HALODB","sxml":""}