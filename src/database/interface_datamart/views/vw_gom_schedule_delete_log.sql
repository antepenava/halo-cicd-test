create or replace force editionable view interface_datamart.vw_gom_schedule_delete_log (
    pk,
    gom_schedule_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_schedule_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_schedule_delete_log src;


-- sqlcl_snapshot {"hash":"1c49adffe802f68cf43e31ec03764e7f7dbc308a","type":"VIEW","name":"VW_GOM_SCHEDULE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}