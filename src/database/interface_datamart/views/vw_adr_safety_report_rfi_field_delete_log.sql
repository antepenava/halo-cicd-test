create or replace force editionable view interface_datamart.vw_adr_safety_report_rfi_field_delete_log (
    pk,
    adr_safety_report_rfi_field_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_safety_report_rfi_field_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_adr_safety_report_rfi_field_delete_log src;


-- sqlcl_snapshot {"hash":"474a59d193f2d9b52325b81665ab9b22263ff6c8","type":"VIEW","name":"VW_ADR_SAFETY_REPORT_RFI_FIELD_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}