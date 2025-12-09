create or replace force editionable view interface_datamart.vw_adr_patient_past_drug_delete_log (
    pk,
    adr_patient_past_drug_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_8_r_id as adr_patient_past_drug_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_8_r_delete_log src;


-- sqlcl_snapshot {"hash":"09382e8d738b0c82bd31023a09cf286a5bd24a91","type":"VIEW","name":"VW_ADR_PATIENT_PAST_DRUG_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}