create or replace force editionable view interface_datamart.vw_mpd_substance_name_delete_log (
    pk,
    mpd_substance_name_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_name_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_name_delete_log src;


-- sqlcl_snapshot {"hash":"25ad9710af7382a7eecd0199928e53cbbe9bd059","type":"VIEW","name":"VW_MPD_SUBSTANCE_NAME_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}