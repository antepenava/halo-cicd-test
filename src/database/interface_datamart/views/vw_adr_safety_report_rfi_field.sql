create or replace force editionable view interface_datamart.vw_adr_safety_report_rfi_field (
    adr_safety_report_rfi_field_id,
    adr_safety_report_rfi_id,
    field_name,
    field_value,
    last_modified_date,
    source_rowid
) as
    select
        src.adr_safety_report_rfi_field_id,
        src.adr_safety_report_rfi_id,
        src.field_name,
        src.field_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_adr_safety_report_rfi_field src;


-- sqlcl_snapshot {"hash":"eb5142b37b483c25c191538e544b3af2ad763c58","type":"VIEW","name":"VW_ADR_SAFETY_REPORT_RFI_FIELD","schemaName":"INTERFACE_DATAMART","sxml":""}