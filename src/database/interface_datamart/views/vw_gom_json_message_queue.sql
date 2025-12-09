create or replace force editionable view interface_datamart.vw_gom_json_message_queue (
    gom_json_message_queue_id,
    session_id,
    json_data,
    created_timestamp,
    processed_timestamp,
    error_timestamp,
    source_rowid
) as
    select
        src.gom_json_message_queue_id,
        src.session_id,
        src.json_data,
        src.created_timestamp,
        src.processed_timestamp,
        src.error_timestamp,
        src.rowid as source_rowid
    from
        halodb.vw_gom_json_message_queue src;


-- sqlcl_snapshot {"hash":"c06b23d7135687ea86c5fc3049ece0670ca0f92e","type":"VIEW","name":"VW_GOM_JSON_MESSAGE_QUEUE","schemaName":"INTERFACE_DATAMART","sxml":""}