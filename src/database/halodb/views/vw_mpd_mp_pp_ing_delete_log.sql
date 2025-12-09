create or replace force editionable view halodb.vw_mpd_mp_pp_ing_delete_log (
    pk,
    mpd_mp_pp_ing_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_ing_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_mp_pp_ing_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"235fc82261a1ff78fb31558e5633b9b92ccff608","type":"VIEW","name":"VW_MPD_MP_PP_ING_DELETE_LOG","schemaName":"HALODB","sxml":""}