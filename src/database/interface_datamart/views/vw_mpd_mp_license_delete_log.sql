create or replace force editionable view interface_datamart.vw_mpd_mp_license_delete_log (
    pk,
    mpd_mp_license_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_license_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_license_delete_log src;


-- sqlcl_snapshot {"hash":"5d8e2cf78da03c38472005786d87b71c4ea56edc","type":"VIEW","name":"VW_MPD_MP_LICENSE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}