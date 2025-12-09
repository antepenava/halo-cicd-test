create or replace force editionable view interface_datamart.vw_gom_notifications_delete_log (
    pk,
    gom_notifications_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_notifications_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_notifications_delete_log src;


-- sqlcl_snapshot {"hash":"64973353cc80bbc3c203f476f8ea78079d36c2b4","type":"VIEW","name":"VW_GOM_NOTIFICATIONS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}