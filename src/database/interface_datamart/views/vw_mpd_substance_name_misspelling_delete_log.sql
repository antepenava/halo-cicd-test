create or replace force editionable view interface_datamart.vw_mpd_substance_name_misspelling_delete_log (
    pk,
    mpd_substance_name_misspelling_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_name_misspelling_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_name_misspelling_delete_log src;


-- sqlcl_snapshot {"hash":"aee4233db4159ea7157fa35b0540704e42543a43","type":"VIEW","name":"VW_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}