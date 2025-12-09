create or replace force editionable view halodb.vw_mpd_message_delete_log (
    pk,
    mpd_message_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_message_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_message_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"5a09872c4f68a66a28c612e8ab3a86cd0ae58d11","type":"VIEW","name":"VW_MPD_MESSAGE_DELETE_LOG","schemaName":"HALODB","sxml":""}