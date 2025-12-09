create or replace force editionable view interface_datamart.vw_gom_textract_queue (
    gom_textract_queue_id,
    master_id,
    created,
    completed,
    ws_response,
    object_store_ref_key,
    source_rowid
) as
    select
        src.jobid as gom_textract_queue_id,
        src.master_id,
        src.created,
        src.completed,
        src.ws_response,
        src.object_store_ref_key,
        src.rowid as source_rowid
    from
        halodb.vw_gom_textract_queue src;


-- sqlcl_snapshot {"hash":"08c94eee5337ed369821d71ada645a349759e137","type":"VIEW","name":"VW_GOM_TEXTRACT_QUEUE","schemaName":"INTERFACE_DATAMART","sxml":""}