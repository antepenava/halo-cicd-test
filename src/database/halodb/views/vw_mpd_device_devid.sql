create or replace force editionable view halodb.vw_mpd_device_devid (
    mpd_device_id,
    mpd_st_source_id,
    device_nomenclature_code_system,
    device_nomenclature_value,
    sender_local_code,
    mpd_device_devid_id,
    last_modified_date
) as
    select
        mpd_device_id,
        mpd_st_source_id,
        device_nomenclature_code_system,
        device_nomenclature_value,
        sender_local_code,
        mpd_device_devid_id,
        last_modified_date
    from
        halodb.mpd_device_devid
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"02ee1455ca4163d36592e5fb04c987954daf65e1","type":"VIEW","name":"VW_MPD_DEVICE_DEVID","schemaName":"HALODB","sxml":""}