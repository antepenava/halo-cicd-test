create or replace force editionable view interface_datamart.vw_mpd_sp_delete_log (
    pk,
    mpd_sp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sp_delete_log src;


-- sqlcl_snapshot {"hash":"e8671089999ae86340e616bde847fe35ad3075d2","type":"VIEW","name":"VW_MPD_SP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}