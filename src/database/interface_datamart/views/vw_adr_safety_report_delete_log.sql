create or replace force editionable view interface_datamart.vw_adr_safety_report_delete_log (
    pk,
    adr_safety_report_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_id as adr_safety_report_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_delete_log src;


-- sqlcl_snapshot {"hash":"f09214d8946ccd3d286bede241df01845771fbbe","type":"VIEW","name":"VW_ADR_SAFETY_REPORT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}