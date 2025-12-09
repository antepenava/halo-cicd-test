create or replace force editionable view interface_datamart.vw_mpd_mp_group_delete_log (
    pk,
    mpd_mp_group_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_group_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_group_delete_log src;


-- sqlcl_snapshot {"hash":"e61c20235391a2195846ba0a31e52ecb130623d9","type":"VIEW","name":"VW_MPD_MP_GROUP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}