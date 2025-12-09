create or replace force editionable view interface_datamart.vw_adr_patient_autopsy_delete_log (
    pk,
    adr_patient_autopsy_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_9_4_r_id as adr_patient_autopsy_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_9_4_r_delete_log src;


-- sqlcl_snapshot {"hash":"d2dfde684f9c73a596760f24f8f61107e0335e2f","type":"VIEW","name":"VW_ADR_PATIENT_AUTOPSY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}