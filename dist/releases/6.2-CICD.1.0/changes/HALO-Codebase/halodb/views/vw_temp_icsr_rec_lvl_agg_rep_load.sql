-- liquibase formatted sql
-- changeset HALODB:1764329941213 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_rec_lvl_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_rec_lvl_agg_rep_load.sql:null:8869b476f6e2eb6f51c4ebe1db77bb0b589bdb9e:create

create or replace force editionable view halodb.vw_temp_icsr_rec_lvl_agg_rep_load (
    master_id,
    revision,
    wf_task_instance_completed,
    wf_task_instance_taskid,
    wf_task_instance_completedtime,
    wf_task_instance_dueby,
    wf_task_instance_login_user_id,
    wf_task_name,
    wf_name,
    case_intake_id,
    affiliate_incident_creation_date_d,
    incident_patient_death_cause_reported_meddra_code_llt,
    incident_patient_death_cause_determined_meddra_code_llt,
    incident_patient_drug_history_reported_drug,
    incident_case_identifier_d,
    incident_study_reg_number_d,
    incident_patient_medical_history_meddra_code,
    susar_charval1,
    incident_causality_assessment,
    incident_listedness_d,
    product_name_coded_conmed,
    product_name_coded_interacting,
    incident_patient_pregnancy_gestation_period_event_d,
    incident_linked_report,
    entity_id
) as
    select
        master_id,
        revision,
        wf_task_instance_completed,
        wf_task_instance_taskid,
        wf_task_instance_completedtime,
        wf_task_instance_dueby,
        wf_task_instance_login_user_id,
        wf_task_name,
        wf_name,
        case_intake_id,
        affiliate_incident_creation_date_d,
        incident_patient_death_cause_reported_meddra_code_llt,
        incident_patient_death_cause_determined_meddra_code_llt,
        incident_patient_drug_history_reported_drug,
        incident_case_identifier_d,
        incident_study_reg_number_d,
        incident_patient_medical_history_meddra_code,
        susar_charval1,
        incident_causality_assessment,
        incident_listedness_d,
        product_name_coded_conmed,
        product_name_coded_interacting,
        incident_patient_pregnancy_gestation_period_event_d,
        incident_linked_report,
        entity_id
    from
        halodb.temp_icsr_rec_lvl_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

