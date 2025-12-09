create or replace force editionable view interface_datamart.vw_adr_patient_delete_log (
    pk,
    adr_patient_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_id as adr_patient_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_delete_log src;


-- sqlcl_snapshot {"hash":"f7c354a9eab6a7384a5e37f9fad89d8209dec134","type":"VIEW","name":"VW_ADR_PATIENT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}