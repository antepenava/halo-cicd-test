create or replace force editionable view interface_datamart.vw_gom_cvw_export_status_queue (
    queue_id,
    master_id,
    revision,
    status,
    last_modified_date,
    source_rowid
) as
    select
        src.queue_id,
        src.master_id,
        src.revision,
        src.status,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_cvw_export_status_queue src;


-- sqlcl_snapshot {"hash":"1bc08c853c0ee0ece26f7f66843d5d1259ebbeb5","type":"VIEW","name":"VW_GOM_CVW_EXPORT_STATUS_QUEUE","schemaName":"INTERFACE_DATAMART","sxml":""}