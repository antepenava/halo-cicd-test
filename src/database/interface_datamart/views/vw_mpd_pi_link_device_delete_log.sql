create or replace force editionable view interface_datamart.vw_mpd_pi_link_device_delete_log (
    pk,
    mpd_pi_link_device_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_link_device_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_pi_link_device_delete_log src;


-- sqlcl_snapshot {"hash":"3291d94c0f34242a03bdc27c901c88ee6d6bbff6","type":"VIEW","name":"VW_MPD_PI_LINK_DEVICE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}