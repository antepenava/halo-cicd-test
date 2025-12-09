create or replace force editionable view halodb.vw_mpd_mp_prev_dev_prd_delete_log (
    pk,
    mpd_mp_prev_dev_prd_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_prev_dev_prd_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_mp_prev_dev_prd_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"0f44e56ee2ee6649486b085cf3306eb123787149","type":"VIEW","name":"VW_MPD_MP_PREV_DEV_PRD_DELETE_LOG","schemaName":"HALODB","sxml":""}