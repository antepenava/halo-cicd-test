create or replace force editionable view interface_datamart.vw_gom_dev_similar_incidents_delete_log (
    pk,
    gom_dev_similar_incidents_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_similar_incidents_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_dev_similar_incidents_delete_log src;


-- sqlcl_snapshot {"hash":"fa2fafbb65d5163844df13d8dbd4f0052c1e5ccd","type":"VIEW","name":"VW_GOM_DEV_SIMILAR_INCIDENTS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}