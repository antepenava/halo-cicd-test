create or replace force editionable view halodb.vw_mpd_substance_subid_delete_log (
    pk,
    mpd_substance_subid_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_subid_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_substance_subid_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"6e96a86b390e50d45a90fccc9c4b9135ce22af70","type":"VIEW","name":"VW_MPD_SUBSTANCE_SUBID_DELETE_LOG","schemaName":"HALODB","sxml":""}