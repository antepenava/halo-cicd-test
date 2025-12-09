create or replace force editionable view interface_datamart.vw_adr_safety_report_rfi_delete_log (
    pk,
    adr_safety_report_rfi_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_safety_report_rfi_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_adr_safety_report_rfi_delete_log src;


-- sqlcl_snapshot {"hash":"796fd12dbf1900b644705064dab1ce35083780fe","type":"VIEW","name":"VW_ADR_SAFETY_REPORT_RFI_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}