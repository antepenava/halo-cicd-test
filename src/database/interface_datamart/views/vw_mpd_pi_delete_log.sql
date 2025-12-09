create or replace force editionable view interface_datamart.vw_mpd_pi_delete_log (
    pk,
    mpd_pi_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_pi_delete_log src;


-- sqlcl_snapshot {"hash":"de313831f910c72b651ad0591228d3d140dba0b2","type":"VIEW","name":"VW_MPD_PI_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}