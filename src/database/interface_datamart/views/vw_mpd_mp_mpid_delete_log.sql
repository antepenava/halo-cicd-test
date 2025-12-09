create or replace force editionable view interface_datamart.vw_mpd_mp_mpid_delete_log (
    pk,
    mpd_mp_mpid_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_mpid_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_mpid_delete_log src;


-- sqlcl_snapshot {"hash":"04ab078c6fd66037b40b06fa57811cd723ec04b4","type":"VIEW","name":"VW_MPD_MP_MPID_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}