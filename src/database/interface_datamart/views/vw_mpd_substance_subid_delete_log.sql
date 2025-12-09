create or replace force editionable view interface_datamart.vw_mpd_substance_subid_delete_log (
    pk,
    mpd_substance_subid_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_subid_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_substance_subid_delete_log src;


-- sqlcl_snapshot {"hash":"b84ae23ee4a6c7bd53295422106254014b8c5128","type":"VIEW","name":"VW_MPD_SUBSTANCE_SUBID_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}