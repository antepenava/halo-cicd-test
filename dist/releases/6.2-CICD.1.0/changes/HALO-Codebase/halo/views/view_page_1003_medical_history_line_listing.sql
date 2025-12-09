-- liquibase formatted sql
-- changeset HALO:1764329061157 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_1003_medical_history_line_listing.sql
-- sqlcl_snapshot src/database/halo/views/view_page_1003_medical_history_line_listing.sql:null:b0adf8d70309547d1249898331b758876569af56:create

create or replace force editionable view halo.view_page_1003_medical_history_line_listing (
    master_id,
    c_1_1_case_number,
    c_1_3_source,
    c_1_5_case_receive_date,
    c_1_4_case_receipt_date,
    c_5_4_study_type,
    c_5_3_study_id,
    c_5_1_r_1_eudract_no,
    case_ser_calculated,
    d_7_1_r_1b_medical_history,
    d_7_1_r_2_start_date,
    d_7_1_r_3_continuing,
    d_7_1_r_4_end_date,
    d_7_1_r_6_family_history,
    e_i_2_1b_event_soc,
    e_i_9_country,
    patient_age,
    d_5_patient_sex,
    d_1_4_patient_subj_number,
    d_2_1_patient_dob,
    d_2_3_patient_age_group,
    product_id,
    g_k_2_5_product,
    g_k_2_5_blinded,
    g_k_2_5_blinding_status,
    g_k_4_r_9_1_drug_form,
    g_k_4_r_product_route,
    g_k_2_4_r_product_dose_and_freq,
    g_k_8_drug_action_taken,
    g_k_4_r_treatment_dates,
    g_k_4_r_treatment_duration,
    e_i_2_1b_event_pt,
    e_i_1_2_ae_verbatim_reported,
    e_i_3_2_event_seriousness,
    e_i_7_event_outcome,
    e_i_4_event_onset_date,
    e_i_5_event_stop_date,
    e_i_2_1b_event_llt,
    e_i_intensity,
    g_k_9_i_event_listedness,
    g_k_9_i_event_causality,
    g_k_9_i_event_causality_reported,
    g_k_9_i_event_causality_worst_case,
    susar,
    g_k_9_i_drug_adm_to_event_interval,
    h_4_company_comment,
    g_k_9_i_2_r_3_eu_causality,
    g_k_9_i_2_r_3_eu_reported_causality,
    g_k_9_i_2_r_3_eu_worst_causality,
    e_i_3_2a_serious_death,
    e_i_3_2b_serious_lt,
    e_i_3_2c_serious_hosp,
    e_i_3_2d_serious_disabling,
    e_i_3_2e_serious_congenital_anomaly,
    e_i_3_2f_other,
    event_llt_code,
    event_pt_code,
    revision
) as
    select
        ll.master_id,
        ll.c_1_1_case_number,
        ll.c_1_3_source,
        ll.c_1_5_case_receive_date,
        ll.c_1_4_case_receipt_date,
        ll.c_5_4_study_type,
        ll.c_5_3_study_id,
        ll.c_5_1_r_1_eudract_no,
        ll.case_ser_calculated,
        mh.d_7_1_r_1b d_7_1_r_1b_medical_history,
        mh.d_7_1_r_2  d_7_1_r_2_start_date,
        mh.d_7_1_r_3  d_7_1_r_3_continuing,
        mh.d_7_1_r_4  d_7_1_r_4_end_date,
        mh.d_7_1_r_6  d_7_1_r_6_family_history,
        ll.e_i_2_1b_event_soc,
        ll.e_i_9_country,
        ll.patient_age,
        ll.d_5_patient_sex,
        ll.d_1_4_patient_subj_number,
        ll.d_2_1_patient_dob,
        ll.d_2_3_patient_age_group,
        ll.product_id,
        ll.g_k_2_5_product,
        ll.g_k_2_5_blinded,
        ll.g_k_2_5_blinding_status,
        ll.g_k_4_r_9_1_drug_form,
        ll.g_k_4_r_product_route,
        ll.g_k_2_4_r_product_dose_and_freq,
        ll.g_k_8_drug_action_taken,
        ll.g_k_4_r_treatment_dates,
        ll.g_k_4_r_treatment_duration,
        ll.e_i_2_1b_event_pt,
        ll.e_i_1_2_ae_verbatim_reported,
        ll.e_i_3_2_event_seriousness,
        ll.e_i_7_event_outcome,
        ll.e_i_4_event_onset_date,
        ll.e_i_5_event_stop_date,
        ll.e_i_2_1b_event_llt,
        ll.e_i_intensity,
        ll.g_k_9_i_event_listedness,
        ll.g_k_9_i_event_causality,
        ll.g_k_9_i_event_causality_reported,
        ll.g_k_9_i_event_causality_worst_case,
        ll.susar,
        ll.g_k_9_i_drug_adm_to_event_interval,
        ll.h_4_company_comment,
        ll.g_k_9_i_2_r_3_eu_causality,
        ll.g_k_9_i_2_r_3_eu_reported_causality,
        ll.g_k_9_i_2_r_3_eu_worst_causality,
        ll.e_i_3_2a_serious_death,
        ll.e_i_3_2b_serious_lt,
        ll.e_i_3_2c_serious_hosp,
        ll.e_i_3_2d_serious_disabling,
        ll.e_i_3_2e_serious_congenital_anomaly,
        ll.e_i_3_2f_other,
        ll.event_llt_code,
        ll.event_pt_code,
        ll.revision
    from
             (
            select
                master_id,
                c_1_1_case_number,
                c_1_3_source,
                c_1_5_case_receive_date,
                c_1_4_case_receipt_date,
                c_5_4_study_type,
                c_5_3_study_id,
                c_5_1_r_1_eudract_no,
                case_ser_calculated,
                listagg(e_i_2_1b_event_soc, ', ')                  e_i_2_1b_event_soc,
                listagg(e_i_9_country, ', ')                       e_i_9_country,
                patient_age,
                d_5_patient_sex,
                d_1_4_patient_subj_number,
                d_2_1_patient_dob,
                d_2_3_patient_age_group,
                listagg(product_id, ', ')                          product_id,
                listagg(g_k_2_5_product, ', ')                     g_k_2_5_product,
                listagg(g_k_2_5_blinded, ', ')                     g_k_2_5_blinded,
                listagg(g_k_2_5_blinding_status, ', ')             g_k_2_5_blinding_status,
                listagg(g_k_4_r_9_1_drug_form, ', ')               g_k_4_r_9_1_drug_form,
                listagg(g_k_4_r_product_route, ', ')               g_k_4_r_product_route,
                listagg(g_k_2_4_r_product_dose_and_freq, ', ')     g_k_2_4_r_product_dose_and_freq,
                listagg(g_k_8_drug_action_taken, ', ')             g_k_8_drug_action_taken,
                listagg(g_k_4_r_treatment_dates, ', ')             g_k_4_r_treatment_dates,
                listagg(g_k_4_r_treatment_duration, ', ')          g_k_4_r_treatment_duration,
                listagg(e_i_2_1b_event_pt, ', ')                   e_i_2_1b_event_pt,
                listagg(e_i_1_2_ae_verbatim_reported, ', ')        e_i_1_2_ae_verbatim_reported,
                listagg(e_i_3_2_event_seriousness, ', ')           e_i_3_2_event_seriousness,
                listagg(e_i_7_event_outcome, ', ')                 e_i_7_event_outcome,
                listagg(e_i_4_event_onset_date, ', ')              e_i_4_event_onset_date,
                listagg(e_i_5_event_stop_date, ', ')               e_i_5_event_stop_date,
                listagg(e_i_2_1b_event_llt, ', ')                  e_i_2_1b_event_llt,
                listagg(e_i_intensity, ', ')                       e_i_intensity,
                listagg(g_k_9_i_event_listedness, ', ')            g_k_9_i_event_listedness,
                listagg(g_k_9_i_event_causality, ', ')             g_k_9_i_event_causality,
                listagg(g_k_9_i_event_causality_reported, ', ')    g_k_9_i_event_causality_reported,
                listagg(g_k_9_i_event_causality_worst_case, ', ')  g_k_9_i_event_causality_worst_case,
                listagg(susar, ', ')                               susar,
                listagg(g_k_9_i_drug_adm_to_event_interval, ', ')  g_k_9_i_drug_adm_to_event_interval,
                h_4_company_comment,
                listagg(g_k_9_i_2_r_3_eu_causality, ', ')          g_k_9_i_2_r_3_eu_causality,
                listagg(g_k_9_i_2_r_3_eu_reported_causality, ', ') g_k_9_i_2_r_3_eu_reported_causality,
                listagg(g_k_9_i_2_r_3_eu_worst_causality, ', ')    g_k_9_i_2_r_3_eu_worst_causality,
                listagg(e_i_3_2a_serious_death, ', ')              e_i_3_2a_serious_death,
                listagg(e_i_3_2b_serious_lt, ', ')                 e_i_3_2b_serious_lt,
                listagg(e_i_3_2c_serious_hosp, ', ')               e_i_3_2c_serious_hosp,
                listagg(e_i_3_2d_serious_disabling, ', ')          e_i_3_2d_serious_disabling,
                listagg(e_i_3_2e_serious_congenital_anomaly, ', ') e_i_3_2e_serious_congenital_anomaly,
                listagg(e_i_3_2f_other, ', ')                      e_i_3_2f_other,
                listagg(event_llt_code, ', ')                      event_llt_code,
                listagg(event_pt_code, ', ')                       event_pt_code,
                revision
            from
                view_page_1002_dsur_line_listing ll
            group by
                master_id,
                c_1_1_case_number,
                c_1_3_source,
                c_1_5_case_receive_date,
                c_1_4_case_receipt_date,
                c_5_4_study_type,
                c_5_3_study_id,
                c_5_1_r_1_eudract_no,
                case_ser_calculated,
                patient_age,
                d_5_patient_sex,
                d_1_4_patient_subj_number,
                d_2_1_patient_dob,
                d_2_3_patient_age_group,
                h_4_company_comment,
                revision
        ) ll
/* Join - we are not showing records without med. hist */
        join view_gom_e2br3_d_7_1_r mh on mh.master_id = ll.master_id
                                          and ll.revision = mh.revision
/* OBS: Main filters are applied in VIEW_PAGE_1002_DSUR_LINE_LISTING */
    where
        ( ( ll.master_id ) in (
    
    /* Product selection */
            select
                c.master_id
            from
                     view_gom_e2br3_c c
                join gom_process_child  dsur_conf on dsur_conf.child_current_revision = 1
                                                    and dsur_conf.page_id = 143
                                                    and dsur_conf.child_id = v('P119_MASTER_ID')
                                                    and child_current_revision = 1
                join gom_process_master gm on c.revision = gm.revision
                                              and c.master_id = gm.master_id
                                              and gm.current_revision = 1
                                              and nvl(gm.master_deactivated, 0) = 0
            where
        /* SMQ */
                ( dsur_conf.child_char255_7 is null
                  or (
                    select
                        count(1)
                    from
                             meddra_smq_x_pt x
                        join meddra_smq_config c on c.id = x.smq_id
                    where
                            x.pt_code = mh.pt_code
                        and c.id = dsur_conf.child_char255_7
                ) > 0 )
        ) );

