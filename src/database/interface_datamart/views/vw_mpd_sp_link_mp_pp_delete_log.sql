create or replace force editionable view interface_datamart.vw_mpd_sp_link_mp_pp_delete_log (
    pk,
    mpd_sp_link_mp_pp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_link_mp_pp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sp_link_mp_pp_delete_log src;


-- sqlcl_snapshot {"hash":"15c536035edece64b4004cfe7f298bfeb03a58b4","type":"VIEW","name":"VW_MPD_SP_LINK_MP_PP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}