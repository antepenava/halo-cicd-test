create or replace force editionable view interface_datamart.vw_adr_message_queue (
    error_timestamp,
    json_data,
    source_rowid
) as
    select
        src.error_timestamp,
        src.json_data,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_icsr_message_queue src;


-- sqlcl_snapshot {"hash":"4a35c00446c560e2535487b9eb811fe49829fd5a","type":"VIEW","name":"VW_ADR_MESSAGE_QUEUE","schemaName":"INTERFACE_DATAMART","sxml":""}