create or replace force editionable view interface_datamart.vw_mpd_mp_package_delete_log (
    pk,
    mpd_mp_package_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_package_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_package_delete_log src;


-- sqlcl_snapshot {"hash":"7e852babba62bcc1ae58bff84c358453bb5d90c6","type":"VIEW","name":"VW_MPD_MP_PACKAGE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}