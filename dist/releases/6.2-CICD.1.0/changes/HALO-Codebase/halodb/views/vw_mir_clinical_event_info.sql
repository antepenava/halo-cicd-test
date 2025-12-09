-- liquibase formatted sql
-- changeset HALODB:1764329926645 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_clinical_event_info.sql:null:bdd403cf5c5cd1058c7e958346382b86c02eff25:create

create or replace force editionable view halodb.vw_mir_clinical_event_info (
    mir_clinical_event_info_id,
    event_description_narrative,
    imdrf_code_missing,
    num_patients_involved,
    current_dev_loc,
    current_dev_loc_other_text,
    dev_operator_at_event,
    dev_operator_at_event_other,
    dev_usage,
    dev_usage_other,
    master_id,
    revision,
    created_date,
    corona_confirmed_flag,
    devices_involved,
    mfr_contacted_flag,
    covid_test_confirmed_flag,
    covid_test_details,
    injury_status,
    mp_supplier,
    summary_flag,
    summary_count,
    last_modified_date,
    event_procedure_type,
    patient_remedial_action
) as
    select
        mir_clinical_event_info_id,
        event_description_narrative,
        imdrf_code_missing,
        num_patients_involved,
        current_dev_loc,
        current_dev_loc_other_text,
        dev_operator_at_event,
        dev_operator_at_event_other,
        dev_usage,
        dev_usage_other,
        master_id,
        revision,
        created_date,
        corona_confirmed_flag,
        devices_involved,
        mfr_contacted_flag,
        covid_test_confirmed_flag,
        covid_test_details,
        injury_status,
        mp_supplier,
        summary_flag,
        summary_count,
        last_modified_date,
        event_procedure_type,
        patient_remedial_action
    from
        halodb.mir_clinical_event_info
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

