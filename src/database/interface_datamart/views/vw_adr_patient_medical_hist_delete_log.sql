create or replace force editionable view interface_datamart.vw_adr_patient_medical_hist_delete_log (
    pk,
    adr_patient_medical_hist_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_7_1_r_id as adr_patient_medical_hist_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_7_1_r_delete_log src;


-- sqlcl_snapshot {"hash":"1e706d1ba6a25d2b862e2b5aebc665b1ed853706","type":"VIEW","name":"VW_ADR_PATIENT_MEDICAL_HIST_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}