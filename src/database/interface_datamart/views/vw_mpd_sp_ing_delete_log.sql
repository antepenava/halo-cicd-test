create or replace force editionable view interface_datamart.vw_mpd_sp_ing_delete_log (
    pk,
    mpd_sp_ing_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_ing_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sp_ing_delete_log src;


-- sqlcl_snapshot {"hash":"b29c89321bbc73bd23b3dcc870b667c1e3cdddf0","type":"VIEW","name":"VW_MPD_SP_ING_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}