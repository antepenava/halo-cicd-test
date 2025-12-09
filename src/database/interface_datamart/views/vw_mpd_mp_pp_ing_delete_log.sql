create or replace force editionable view interface_datamart.vw_mpd_mp_pp_ing_delete_log (
    pk,
    mpd_mp_pp_ing_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_ing_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_pp_ing_delete_log src;


-- sqlcl_snapshot {"hash":"7a8cd6544b9b745d3289c73035817a40c185cc01","type":"VIEW","name":"VW_MPD_MP_PP_ING_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}