create or replace force editionable view interface_datamart.vw_gom_e2br3_argus_icsr_transfer_log_table (
    error_timestamp,
    message,
    text,
    last_modified_date,
    source_rowid
) as
    select
        src.error_timestamp,
        src.message,
        src.text,
        src.error_timestamp as last_modified_date,
        src.rowid           as source_rowid
    from
        halodb.vw_gom_e2br3_argus_icsr_transfer_log_table src;


-- sqlcl_snapshot {"hash":"967b47558d7b88dc704836252f8e683a434e2845","type":"VIEW","name":"VW_GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE","schemaName":"INTERFACE_DATAMART","sxml":""}