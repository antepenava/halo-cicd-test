-- liquibase formatted sql
-- changeset HALO:1764329060344 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_1002_dsur_line_listing_json.sql
-- sqlcl_snapshot src/database/halo/views/view_page_1002_dsur_line_listing_json.sql:null:d1dfe4fc564bc8d4247cfbed0f0f2310bd07fdf0:create

create or replace force editionable view halo.view_page_1002_dsur_line_listing_json (
    incident_drug_event_start_time_interval_d,
    incident_sender_comments,
    incident_master_id,
    record_revision,
    incident_sender_unique_report_id,
    incident_report_type,
    incident_latest_receipt_date,
    incident_first_receipt_date,
    incident_study_type,
    incident_study_number,
    incident_study_reg_number_d,
    incident_seriousness,
    incident_event_meddra_soc_d,
    incident_event_country_occurred,
    incident_patient_age,
    incident_patient_gender,
    incident_patient_investigation_id,
    incident_patient_birth_date,
    incident_patient_age_group,
    incident_product_id,
    incident_drug_name,
    incident_drug_blinding_status,
    incident_drug_pharm_form_id_and_text,
    incident_drug_roa_id_and_text,
    incident_drug_dose_distinct_d,
    incident_drug_dose_interval_distinct_d,
    incident_drug_action_taken,
    incident_drug_dosage_admin_start_end_date_distinct_d,
    incident_drug_administration_duration_distinct_d,
    incident_event_meddra_pt_d,
    incident_event_as_reported,
    incident_event_seriousness,
    incident_event_outcome,
    incident_event_start_date,
    incident_event_stop_date,
    incident_event_meddra_llt_d,
    incident_event_intensity,
    incident_drug_event_listedness_primary,
    incident_drug_event_assessmnent_result_determined_d,
    incident_drug_event_assessment_result_reported_d,
    incident_drug_event_assessment_result_worsecase_d,
    susar_d
) as
    select
        nvl(incident_drug_event_start_time_interval_d, '')                                                                                        incident_drug_event_start_time_interval_d
        ,
        nvl(incident_sender_comments, '')                                                                                                         incident_sender_comments
        ,
        nvl(incident_master_id, '')                                                                                                               incident_master_id
        ,
        nvl(record_revision, '')                                                                                                                  record_revision
        ,
        nvl(incident_sender_unique_report_id, '')                                                                                                 incident_sender_unique_report_id
        ,
        nvl(incident_report_type, '')                                                                                                             incident_report_type
        ,
        nvl(incident_latest_receipt_date, '')                                                                                                     incident_latest_receipt_date
        ,
        nvl(incident_first_receipt_date, '')                                                                                                      incident_first_receipt_date
        ,
        nvl(incident_study_type, '')                                                                                                              incident_study_type
        ,
        nvl(incident_study_number, '')                                                                                                            incident_study_number
        ,
        nvl(incident_study_reg_number_d, '')                                                                                                      incident_study_reg_number_d
        ,
        nvl(incident_seriousness, '')                                                                                                             incident_seriousness
        ,
        nvl(incident_event_meddra_soc_d, '')                                                                                                      incident_event_meddra_soc_d
        ,
        nvl(incident_event_country_occurred, '')                                                                                                  incident_event_country_occurred
        ,
        nvl(incident_patient_age, '')                                                                                                             incident_patient_age
        ,
        nvl(incident_patient_gender, '')                                                                                                          incident_patient_gender
        ,
        nvl(incident_patient_investigation_id, '')                                                                                                incident_patient_investigation_id
        ,
        nvl(incident_patient_birth_date, '')                                                                                                      incident_patient_birth_date
        ,
        nvl(incident_patient_age_group, '')                                                                                                       incident_patient_age_group
        ,
        nvl(incident_product_id, '')                                                                                                              incident_product_id
        ,
        coalesce(incident_drug_coded_name_mpid, incident_drug_coded_name, incident_drug_reported_name, '')                                        incident_drug_name
        ,
        nvl(incident_drug_blinding_status, '')                                                                                                    incident_drug_blinding_status
        ,
        coalesce(incident_drug_pharm_form_term_id_distinct, incident_drug_pharm_form_description_distinct, '')                                    incident_drug_pharm_form_id_and_text
        ,
        coalesce(incident_drug_dosage_roa_code_id_distinct, incident_drug_dosage_roa_text, '')                                                    incident_drug_roa_id_and_text
        ,
        nvl(incident_drug_dose_distinct_d, '')                                                                                                    incident_drug_dose_distinct_d
        ,
        nvl(incident_drug_dose_interval_distinct_d, '')                                                                                           incident_drug_dose_interval_distinct_d
        ,
        nvl(incident_drug_action_taken, '')                                                                                                       incident_drug_action_taken
        ,
        nvl(incident_drug_dosage_admin_start_end_date_distinct_d, '')                                                                             incident_drug_dosage_admin_start_end_date_distinct_d
        ,
        nvl(incident_drug_administration_duration_distinct_d, '')                                                                                 incident_drug_administration_duration_distinct_d
        ,
        nvl(incident_event_meddra_pt_d, '')                                                                                                       incident_event_meddra_pt_d
        ,
        nvl(incident_event_as_reported, '')                                                                                                       incident_event_as_reported
        ,
        trim(both ',' from trim(both ' ' from decode(incident_event_seriousness_fatal, 'Y', ' Results in Death,', '')
                                              || decode(incident_event_seriousness_life_threatening, 'Y', ' Life Threatening,', '')
                                              || decode(incident_event_seriousness_hospitalisation, 'Y', ' Caused / Prolonged Hospitalisation,'
                                              , '')
                                              || decode(incident_event_seriousness_disabling, 'Y', ' Disabling / Incapacitating,', ''
                                              )
                                              || decode(incident_event_seriousness_congential_anomaly, 'Y', ' Congenital Anomaly / Birth Defect,'
                                              , '') || decode(incident_event_seriousness_medically_important, 'Y', ' Other Medically Important Condition,'
                                              , ''))) as incident_event_seriousness,
        nvl(incident_event_outcome, '')                                                                                                           incident_event_outcome
        ,
        nvl(incident_event_start_date, '')                                                                                                        incident_event_start_date
        ,
        nvl(incident_event_stop_date, '')                                                                                                         incident_event_stop_date
        ,
        nvl(incident_event_meddra_llt_d, '')                                                                                                      incident_event_meddra_llt_d
        ,
        nvl(incident_event_intensity, '')                                                                                                         incident_event_intensity
        ,
        nvl(incident_drug_event_listedness_primary, '')                                                                                           incident_drug_event_listedness_primary
        ,
        nvl(incident_drug_event_assessment_result_determined_d, '')                                                                               incident_drug_event_assessmnent_result_determined_d
        ,
        nvl(incident_drug_event_assessment_result_reported_d, '')                                                                                 incident_drug_event_assessment_result_reported_d
        ,
        nvl(incident_drug_event_assessment_result_worsecase_d, '')                                                                                incident_drug_event_assessment_result_worsecase_d
        ,
        nvl(susar_d, '')                                                                                                                          susar_d
    from
        icsr_event_product_line;

