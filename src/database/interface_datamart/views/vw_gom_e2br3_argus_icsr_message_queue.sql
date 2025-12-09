create or replace force editionable view interface_datamart.vw_gom_e2br3_argus_icsr_message_queue (
    error_timestamp,
    json_data,
    last_modified_date,
    source_rowid
) as
    select
        src.error_timestamp,
        src.json_data,
        src.error_timestamp as last_modified_date,
        src.rowid           as source_rowid
    from
        halodb.vw_gom_e2br3_argus_icsr_message_queue src;


-- sqlcl_snapshot {"hash":"e70d9ba481627e30db8119bf98ba29da9eb89ddc","type":"VIEW","name":"VW_GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE","schemaName":"INTERFACE_DATAMART","sxml":""}