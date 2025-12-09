create or replace force editionable view interface_datamart.vw_mpd_mp_name_delete_log (
    pk,
    mpd_mp_name_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_name_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_name_delete_log src;


-- sqlcl_snapshot {"hash":"d0e8a10f028104160cd3298be1561a8ff3e691ee","type":"VIEW","name":"VW_MPD_MP_NAME_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}