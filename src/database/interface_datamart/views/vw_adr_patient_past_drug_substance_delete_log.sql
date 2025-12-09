create or replace force editionable view interface_datamart.vw_adr_patient_past_drug_substance_delete_log (
    pk,
    adr_patient_past_drug_substance_id,
    master_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_8_r_substance_id as adr_patient_past_drug_substance_id,
        src.master_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_8_r_substance_delete_log src;


-- sqlcl_snapshot {"hash":"df640abbe6abb270ecc6f4a904418f93797b8c9f","type":"VIEW","name":"VW_ADR_PATIENT_PAST_DRUG_SUBSTANCE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}