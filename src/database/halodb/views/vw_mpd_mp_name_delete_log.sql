create or replace force editionable view halodb.vw_mpd_mp_name_delete_log (
    pk,
    mpd_mp_name_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_name_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_mp_name_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"817ab05d435dc4be32bafed265bfa79ff0272a42","type":"VIEW","name":"VW_MPD_MP_NAME_DELETE_LOG","schemaName":"HALODB","sxml":""}