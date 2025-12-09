create or replace force editionable view interface_datamart.vw_mpd_mp_pp_delete_log (
    pk,
    mpd_mp_pp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_pp_delete_log src;


-- sqlcl_snapshot {"hash":"853e15211625912bf2bb3160af064e9c1affeea4","type":"VIEW","name":"VW_MPD_MP_PP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}