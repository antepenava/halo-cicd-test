create or replace force editionable view interface_datamart.vw_mpd_mp_prev_dev_prd_delete_log (
    pk,
    mpd_mp_prev_dev_prd_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_prev_dev_prd_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_prev_dev_prd_delete_log src;


-- sqlcl_snapshot {"hash":"178fcc1bbf87bf4041474ec29e2d8c3cb3f26f01","type":"VIEW","name":"VW_MPD_MP_PREV_DEV_PRD_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}