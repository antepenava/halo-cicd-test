create or replace force editionable view interface_datamart.vw_mpd_mp_ind_delete_log (
    pk,
    mpd_mp_ind_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_ind_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_ind_delete_log src;


-- sqlcl_snapshot {"hash":"033b7044ecda722bab12539bd7b6f3fa0b3a9e26","type":"VIEW","name":"VW_MPD_MP_IND_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}