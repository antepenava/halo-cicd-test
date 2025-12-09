create or replace force editionable view interface_datamart.vw_mpd_pi_link_mp_delete_log (
    pk,
    mpd_pi_link_mp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_link_mp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_pi_link_mp_delete_log src;


-- sqlcl_snapshot {"hash":"6df69b52a738ef4efcfa315a1f4e3abce0462aed","type":"VIEW","name":"VW_MPD_PI_LINK_MP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}