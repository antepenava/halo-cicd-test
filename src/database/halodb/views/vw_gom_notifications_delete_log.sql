create or replace force editionable view halodb.vw_gom_notifications_delete_log (
    pk,
    gom_notifications_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_notifications_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_notifications_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"6b4cc48984d3a147cfc24f4229c8adb751872b35","type":"VIEW","name":"VW_GOM_NOTIFICATIONS_DELETE_LOG","schemaName":"HALODB","sxml":""}