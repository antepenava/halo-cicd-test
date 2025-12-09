create or replace force editionable view interface_datamart.vw_mpd_substance_group_delete_log (
    pk,
    mpd_substance_group_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_group_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_group_delete_log src;


-- sqlcl_snapshot {"hash":"a5a11c3e5d9da3953855d126faf05be51621c1c2","type":"VIEW","name":"VW_MPD_SUBSTANCE_GROUP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}