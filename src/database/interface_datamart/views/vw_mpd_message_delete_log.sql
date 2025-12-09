create or replace force editionable view interface_datamart.vw_mpd_message_delete_log (
    pk,
    mpd_message_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_message_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_message_delete_log src;


-- sqlcl_snapshot {"hash":"e9259179df583a7a65a65b76d5fb383136c55b4d","type":"VIEW","name":"VW_MPD_MESSAGE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}