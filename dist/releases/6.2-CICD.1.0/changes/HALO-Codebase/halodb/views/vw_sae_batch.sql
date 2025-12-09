-- liquibase formatted sql
-- changeset HALODB:1764329939309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sae_batch.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sae_batch.sql:null:3496eb216686c9d31e9c9d8d2acaf2d7caa7d724:create

create or replace force editionable view halodb.vw_sae_batch (
    sae_identifier,
    master_id,
    revision,
    gbni_clinical_investigation,
    eudamed_id,
    ci_title,
    cip_number,
    report_type,
    reporting_period_quarter,
    reporting_period_annual,
    mhra_ci_id,
    org_name,
    contact_first_name,
    contact_last_name,
    contact_email,
    reference_numbers,
    reference_member_states,
    patient_enrolled_to_date,
    devices_used_to_date,
    devices_used_to_date_per_country,
    patient_enrolled_to_date_per_country,
    report_date,
    device_type,
    model_num,
    api_response,
    sae_batch_id,
    last_modified_date,
    iras_project_id
) as
    select
        sae_identifier,
        master_id,
        revision,
        gbni_clinical_investigation,
        eudamed_id,
        ci_title,
        cip_number,
        report_type,
        reporting_period_quarter,
        reporting_period_annual,
        mhra_ci_id,
        org_name,
        contact_first_name,
        contact_last_name,
        contact_email,
        reference_numbers,
        reference_member_states,
        patient_enrolled_to_date,
        devices_used_to_date,
        devices_used_to_date_per_country,
        patient_enrolled_to_date_per_country,
        report_date,
        device_type,
        model_num,
        api_response,
        sae_batch_id,
        last_modified_date,
        iras_project_id
    from
        halodb.sae_batch
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

