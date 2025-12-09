create or replace force editionable view interface_datamart.vw_mpd_substance_group_substance_delete_log (
    pk,
    mpd_substance_group_substance_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_group_substance_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_group_substance_delete_log src;


-- sqlcl_snapshot {"hash":"c4e5d8b279a271d1eef21241d22d27aa7d780cee","type":"VIEW","name":"VW_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}