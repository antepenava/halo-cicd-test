create or replace force editionable view interface_datamart.vw_mpd_device_batch (
    mpd_device_batch_id,
    mpd_device_id,
    batch_num,
    expiration_date,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_device_batch_id,
        src.mpd_device_id,
        src.batch_num,
        src.expiration_date,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_device_batch src;


-- sqlcl_snapshot {"hash":"fde0f078383f50c1c8fd1341bca9dd4691abe349","type":"VIEW","name":"VW_MPD_DEVICE_BATCH","schemaName":"INTERFACE_DATAMART","sxml":""}