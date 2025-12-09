create or replace force editionable view halodb.vw_mpd_pi_delete_log (
    pk,
    mpd_pi_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_pi_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"190f66f12c09878d2ffaa0bd4983d44c8218a1ec","type":"VIEW","name":"VW_MPD_PI_DELETE_LOG","schemaName":"HALODB","sxml":""}