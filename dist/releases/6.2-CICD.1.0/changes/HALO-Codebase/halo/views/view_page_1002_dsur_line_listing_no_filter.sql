-- liquibase formatted sql
-- changeset HALO:1764329060942 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_1002_dsur_line_listing_no_filter.sql
-- sqlcl_snapshot src/database/halo/views/view_page_1002_dsur_line_listing_no_filter.sql:null:fdf7086acdfc5691de47b4e72fc5134be9441a5f:create

create or replace force editionable view halo.view_page_1002_dsur_line_listing_no_filter (
    master_id,
    c_1_1_case_number,
    c_1_3_source,
    c_1_5_case_receive_date,
    c_1_4_case_receipt_date,
    c_5_4_study_type,
    c_5_3_study_id,
    c_5_1_r_1_eudract_no,
    case_ser_calculated,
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
    revision,
    invalid_types,
    coded_indication,
    ae_dechallenge,
    ae_rechallenge,
    lot_no,
    event_hlt_name,
    event_hlgt_name,
    narrative,
    pregnant,
    medical_history,
    event_duration,
    medically_confirmed,
    event_onset_latency,
    medical_history_hlt,
    medical_history_hlgt,
    g_k_1_product_role,
    classifications,
    date_of_death,
    death_cause_reported_llt,
    death_cause_determined_llt,
    datasheet_listedness,
    event_id,
    e2b_references,
    g_k_8_drug_action_taken_r3,
    e_i_7_event_outcome_r3
) as
    select
  /* 
  ---------------------------
  WARNING: LEGACY VIEW - NOT MAINTAINED, 22-SEP-2023, PSP 
  ------------------------------ 
  */
        master_id,
        c_1_1_case_number,
        c_1_3_source,
        c_1_5_case_receive_date,
        c_1_4_case_receipt_date,
        c_5_4_study_type,
        c_5_3_study_id,
        c_5_1_r_1_eudract_no,
        case_ser_calculated,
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
        revision,
        invalid_types,
        coded_indication,
        ae_dechallenge,
        ae_rechallenge,
        lot_no,
        event_hlt_name,
        event_hlgt_name,
        narrative,
        pregnant,
        medical_history,
        event_duration,
        medically_confirmed,
        event_onset_latency,
        medical_history_hlt,
        medical_history_hlgt,
        g_k_1_product_role,
        classifications,
        date_of_death,
        death_cause_reported_llt,
        death_cause_determined_llt,
        datasheet_listedness,
        event_id,
        e2b_references,
        g_k_8_drug_action_taken_r3,
        e_i_7_event_outcome_r3
    from
        (
            select
                main.master_id,
                main.c_1_1_case_number,
                main.c_1_3_source,
                main.c_1_5_case_receive_date,
                main.c_1_4_case_receipt_date,
                main.c_5_4_study_type,
                main.c_5_3_study_id,
                main.c_5_1_r_1_eudract_no,
                main.case_ser_calculated,
                main.e_i_2_1b_event_soc,
                main.e_i_9_country,
                main.patient_age,
                main.d_5_patient_sex,
                main.d_1_4_patient_subj_number,
                main.d_2_1_patient_dob,
                main.d_2_3_patient_age_group,
                main.product_id,
                main.g_k_2_5_product,
                main.g_k_2_5_blinded,
                main.g_k_2_5_blinding_status,
                main.g_k_4_r_9_1_drug_form,
                main.g_k_4_r_product_route,
                main.g_k_2_4_r_product_dose_and_freq,
                main.g_k_8_drug_action_taken,
                main.g_k_4_r_treatment_dates,
                main.g_k_4_r_treatment_duration,
                main.e_i_2_1b_event_pt,
                main.e_i_1_2_ae_verbatim_reported,
                main.e_i_3_2_event_seriousness,
                main.e_i_7_event_outcome,
                main.e_i_4_event_onset_date,
                main.e_i_5_event_stop_date,
                main.e_i_2_1b_event_llt,
                main.e_i_intensity,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_listedness    g_k_9_i_event_listedness,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3             g_k_9_i_event_causality,
                view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3    g_k_9_i_event_causality_reported,
                case
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                         or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                        'Reasonable possibility'
                    else
                        'No reasonable possibility'
                end                                              g_k_9_i_event_causality_worst_case,
                case
                    when e_i_3_2_event_seriousness is not null
                         and ( view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                               or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 )
                         and view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_listedness = 'Unlisted' then
                        '*'
                    else
                        ' '
                end                                              susar,
                case
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a is null then
                        '-'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 60    then
                        view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a || ' seconds'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 3600  then
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 60), 1)
                        || ' minutes'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 86400 then
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 3600), 1)
                        || ' hours'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 86400 then
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 3600), 1)
                        || ' hours'
                    else
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 86400), 1)
                        || ' days'
                end                                              g_k_9_i_drug_adm_to_event_interval,
                dbms_lob.substr(main.h_4_company_comment, 2000)  h_4_company_comment,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu          g_k_9_i_2_r_3_eu_causality,
                view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu g_k_9_i_2_r_3_eu_reported_causality,
                case
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                         or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                        1
                    else
                        2
                end                                              g_k_9_i_2_r_3_eu_worst_causality,
                main.e_i_3_2a                                    e_i_3_2a_serious_death,
                main.e_i_3_2b                                    e_i_3_2b_serious_lt,
                main.e_i_3_2c                                    e_i_3_2c_serious_hosp,
                main.e_i_3_2d                                    e_i_3_2d_serious_disabling,
                main.e_i_3_2e                                    e_i_3_2e_serious_congenital_anomaly,
                main.e_i_3_2f                                    e_i_3_2f_other,
                main.llt_code                                    event_llt_code,
                main.pt_code                                     event_pt_code,
                main.revision,
                main.invalid_types                               invalid_types,
                (
                    select
                        listagg(llt.llt_name
                                || ' ('
                                || llt.pt_code
                                || ')', '; ' on overflow truncate)
                    from
                             gom_e2br3_g_k_7_r r
                        join meddra_low_level_term llt on r.g_k_7_r_2b = llt.llt_code
                                                          and to_char(global_config.get_value_number(
                            p_parameter => 'MedDRA',
                            p_key       => 'MEDDRA_CURRENT_VERSION'
                        )) = to_char(llt.meddra_version)
                                                          and llt.language_code = 'EN'   -- Checked
                    where
                            r.master_id = main.master_id
                        and r.revision = main.revision
                        and r.product_id = main.prod_id
                )                                                coded_indication,
                view_gom_e2br3_g_k_9_i.ae_dechallenge            ae_dechallenge,
                view_gom_e2br3_g_k_9_i.ae_rechallenge            ae_rechallenge,
                (
                    select
                        listagg(r.g_k_4_r_7, '; ' on overflow truncate)
                    from
                        view_gom_e2br3_g_k_4_r r
                    where
                            r.master_id = main.master_id
                        and r.revision = main.revision
                        and r.product_id = main.prod_id
                )                                                lot_no,
                main.hlt_name                                    event_hlt_name,
                main.hlgt_name                                   event_hlgt_name,
                main.narrative,
                main.pregnant,
                main.medical_history_pt                          medical_history,
                main.event_duration,
                main.medically_confirmed,
                main.event_onset_latency,
                main.medical_history_hlt                         medical_history_hlt,
                main.medical_history_hlgt                        medical_history_hlgt,
                main.g_k_1_product_role,
                main.classifications,
                main.date_of_death,
                main.death_cause_reported_llt,
                main.death_cause_determined_llt,
                main.datasheet_listedness,
                main.event_id,
                main.e2b_references,
                main.g_k_8_drug_action_taken_r3,
                main.e_i_7_event_outcome_r3
            from 
/* MAIN SELECT */
                (
                    select
                        gm.master_id                                                                                                                              master_id
                        ,
                        c_1_1                                                                                                                                     c_1_1_case_number
                        ,
                        case_ser_calculated                                                                                                                       case_ser_calculated
                        ,
                        view_gom_e2br3_g_k.g_k_2_5                                                                                                                g_k_2_5_blinding_status
                        ,
                        nvl(view_gom_e2br3_e.e_i_9, '-')                                                                                                          e_i_9_country
                        ,
                        c_1_3                                                                                                                                     c_1_3_source
                        ,
                        c_5_3                                                                                                                                     c_5_3_study_id
                        ,
                        case
                            when d_2_2a is not null then -- Age 
                                d_2_2a
                                || ' '
                                || d_2_2b
                            when d_2_2_1a is not null then -- Gestation period 
                                d_2_2_1a
                                || ' '
                                || d_2_2_1b
                            when d_2_3 is not null then -- Age group 
                                d_2_3
                        end                                                                                                                                       patient_age
                        ,
                        d_5                                                                                                                                       d_5_patient_sex
                        ,
                        d_1_1_4                                                                                                                                   d_1_4_patient_subj_number
                        ,
                        case
                            when g_k_2_5 = 'Yes' then
                                'BLINDED'
                            else
                                (
                                    select
                                        product
                                    from
                                        view_products
                                    where
                                        product_id = view_gom_e2br3_g_k.product_id
                                )
                        end                                                                                                                                       g_k_2_5_product
                        ,
                        case
                            when g_k_2_5 = 'Yes' then
                                'BLINDED'
                            else
                                (
                                    select
                                        listagg(g_k_4_r_9_1, ', ' on overflow truncate)
                                    from
                                        view_gom_e2br3_g_k_4_r
                                    where
                                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                                )
                        end                                                                                                                                       g_k_4_r_9_1_drug_form
                        ,
                        case
                            when g_k_2_5 = 'Yes' then
                                'BLINDED'
                            else
                                (
                                    select
                                        listagg(nvl(g_k_4_r_10_1_codelist, g_k_4_r_10_1),
                                                ', ' on overflow truncate)
                                    from
                                        view_gom_e2br3_g_k_4_r
                                    where
                                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                                )
                        end                                                                                                                                       g_k_4_r_product_route
                        ,
                        case
                            when g_k_2_5 = 'Yes' then
                                'BLINDED'
                            else
                                (
                                    select
                                        listagg(g_k_4_r_1a
                                                || decode(g_k_4_r_1b, null, null, ' ')
                                                || g_k_4_r_1b
                                                || decode(g_k_4_r_2, null, null, ' ')
                                                || g_k_4_r_2
                                                || decode(g_k_4_r_3, null, null, ' ')
                                                || g_k_4_r_3,
                                                ', ' on overflow truncate)
                                    from
                                        view_gom_e2br3_g_k_4_r
                                    where
                                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                                )
                        end                                                                                                                                       g_k_2_4_r_product_dose_and_freq
                        ,
                        (
                            select
                                listagg(g_k_4_r_4
                                        || decode(g_k_4_r_5, null, null, ' to ' || g_k_4_r_5),
                                        ', ' on overflow truncate)
                            from
                                view_gom_e2br3_g_k_4_r
                            where
                                    view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                        )                                                                                                                                         g_k_4_r_treatment_dates
                        ,
                        (
                            select
                                listagg(g_k_4_r_6a
                                        || decode(g_k_4_r_6b, null, null, ' ' || g_k_4_r_6b),
                                        ', ' on overflow truncate)
                            from
                                view_gom_e2br3_g_k_4_r
                            where
                                    view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                        )                                                                                                                                         g_k_4_r_treatment_duration
                        ,
                        view_gom_e2br3_e.e_i_4                                                                                                                    e_i_4_event_onset_date
                        ,
                        (
                            select
                                pt_name
                            from
                                meddra_pref_term pt
                            where
                                    view_gom_e2br3_e.pt_code = pt.pt_code
                                and global_config.get_value_number(
                                    p_parameter => 'MedDRA',
                                    p_key       => 'MEDDRA_CURRENT_VERSION'
                                ) = pt.meddra_version
                                and pt.language_code = 'EN'   -- Checked
                        )                                                                                                                                         e_i_2_1b_event_pt
                        ,
                        trim(both ',' from trim(both ' ' from decode(e_i_3_2a, 'Yes', ' Results in Death,', '')
                                                              || decode(e_i_3_2b, 'Yes', ' Life Threatening,', '')
                                                              || decode(e_i_3_2c, 'Yes', ' Caused / Prolonged Hospitalisation,', '')
                                                              || decode(e_i_3_2d, 'Yes', ' Disabling / Incapacitating,', '')
                                                              || decode(e_i_3_2e, 'Yes', ' Congenital Anomaly / Birth Defect,', '') || decode
                                                              (e_i_3_2f, 'Yes', ' Other Medically Important Condition,', ''))) as e_i_3_2_event_seriousness
                                                              ,
                        e_i_7                                                                                                                                     e_i_7_event_outcome
                        ,
                        c_1_4                                                                                                                                     c_1_4_case_receipt_date
                        ,
                        view_gom_e2br3_e.e_i_2_1b_soc                                                                                                             e_i_2_1b_event_soc
                        ,
                        view_gom_e2br3_g_k.product_id                                                                                                             product_id
                        ,
                        g_k_2_5                                                                                                                                   g_k_2_5_blinded
                        ,
                        d_2_1                                                                                                                                     d_2_1_patient_dob
                        ,
                        g_k_8                                                                                                                                     g_k_8_drug_action_taken
                        ,
                        view_gom_e2br3_e.e_i_1_2                                                                                                                  e_i_1_2_ae_verbatim_reported
                        ,
                        e_i_5                                                                                                                                     e_i_5_event_stop_date
                        ,
                        e_i_2_1b                                                                                                                                  e_i_2_1b_event_llt
                        ,
                        d_2_3                                                                                                                                     d_2_3_patient_age_group
                        ,
                        c_1_5                                                                                                                                     c_1_5_case_receive_date
                        ,
                        c_5_4                                                                                                                                     c_5_4_study_type
                        ,
                        e_i_intensity                                                                                                                             e_i_intensity
                        ,
                        c_5_1_r_1                                                                                                                                 c_5_1_r_1_eudract_no
                        ,
                        h_4                                                                                                                                       h_4_company_comment
                        ,
                        view_gom_e2br3_e.e_i_3_2a,
                        view_gom_e2br3_e.e_i_3_2b,
                        view_gom_e2br3_e.e_i_3_2c,
                        view_gom_e2br3_e.e_i_3_2d,
                        view_gom_e2br3_e.e_i_3_2e,
                        view_gom_e2br3_e.e_i_3_2f,
                        view_gom_e2br3_e.llt_code,
                        view_gom_e2br3_e.pt_code,
                        gm.revision,
                        (
                            select
                                listagg(x.keyword, ', ' on overflow truncate)
                            from
                                gom_process_master_x_keywords x
                            where
                                    x.master_id = gm.master_id
                                and x.context = 'Invalid case type'
                        )                                                                                                                                         invalid_types
                        ,
                        view_gom_e2br3_e.id                                                                                                                       event_id
                        ,
                        view_gom_e2br3_g_k.id                                                                                                                     prod_id
                        ,
                        (
                            select
                                hlgt_name
                            from
                                meddra_hlgt_pref_term hlgt
                            where
                                    view_gom_e2br3_e.hlgt_code = hlgt.hlgt_code
                                and global_config.get_value_number(
                                    p_parameter => 'MedDRA',
                                    p_key       => 'MEDDRA_CURRENT_VERSION'
                                ) = hlgt.meddra_version
                                and hlgt.language_code = 'EN'   -- Checked
                        )                                                                                                                                         hlgt_name
                        ,
                        (
                            select
                                hlt_name
                            from
                                meddra_hlt_pref_term hlt
                            where
                                    view_gom_e2br3_e.hlt_code = hlt.hlt_code
                                and global_config.get_value_number(
                                    p_parameter => 'MedDRA',
                                    p_key       => 'MEDDRA_CURRENT_VERSION'
                                ) = hlt.meddra_version
                                and hlt.language_code = 'EN'   -- Checked
                        )                                                                                                                                         hlt_name
                        ,
                        view_gom_e2br3_h.h_1                                                                                                                      narrative
                        ,
                        (
                            select
                                keyword
                            from
                                gom_process_master_x_keywords
                            where
                                    master_id = gm.master_id
                                and context = 'PREGNANT'
                        )                                                                                                                                         pregnant
                        ,
                        (
                            select
                                listagg(pt.pt_name, ', ' on overflow truncate) within group(
                                order by
                                    r.id asc
                                )
                            from
                                     view_gom_e2br3_d_7_1_r r
                                join meddra_pref_term pt on r.pt_code = pt.pt_code
                                                            and global_config.get_value_number(
                                    p_parameter => 'MedDRA',
                                    p_key       => 'MEDDRA_CURRENT_VERSION'
                                ) = pt.meddra_version
                                                            and pt.language_code = 'EN'   -- Checked
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                        )                                                                                                                                         medical_history_pt
                        ,
                        view_gom_e2br3_e.e_i_6a
                        || decode(view_gom_e2br3_e.e_i_6b, null, null, ' ' || view_gom_e2br3_e.e_i_6b)                                                            event_duration
                        ,
                        view_gom_e2br3_e.e_i_8                                                                                                                    medically_confirmed
                        ,
                        view_gom_e2br3_e.e_i_onset_latency                                                                                                        event_onset_latency
                        ,
                        (
                            select
                                listagg(hlt.hlt_name, ', ' on overflow truncate) within group(
                                order by
                                    r.id asc
                                )
                            from
                                     view_gom_e2br3_d_7_1_r r
                                join meddra_hlt_pref_term hlt on r.hlt_code = hlt.hlt_code
                                                                 and global_config.get_value_number(
                                    p_parameter => 'MedDRA',
                                    p_key       => 'MEDDRA_CURRENT_VERSION'
                                ) = hlt.meddra_version
                                                                 and hlt.language_code = 'EN'   -- Checked
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                        )                                                                                                                                         medical_history_hlt
                        ,
                        (
                            select
                                listagg(hlgt.hlgt_name, ', ' on overflow truncate) within group(
                                order by
                                    r.id asc
                                )
                            from
                                     view_gom_e2br3_d_7_1_r r
                                join meddra_hlgt_pref_term hlgt on r.hlgt_code = hlgt.hlgt_code
                                                                   and global_config.get_value_number(
                                    p_parameter => 'MedDRA',
                                    p_key       => 'MEDDRA_CURRENT_VERSION'
                                ) = hlgt.meddra_version
                                                                   and hlgt.language_code = 'EN'   -- Checked
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                        )                                                                                                                                         medical_history_hlgt
                        ,
                        view_gom_e2br3_g_k.g_k_1                                                                                                                  g_k_1_product_role
                        ,
                        (
                            select
                                listagg(x.keyword, ', ' on overflow truncate)
                            from
                                gom_process_master_x_keywords x
                            where
                                    x.master_id = gm.master_id
                                and x.context = 'CLASSIFICATION'
                        )                                                                                                                                         classifications
                        ,
                        (
                            select
                                d_9_1
                            from
                                gom_e2br3_d
                            where
                                    master_id = gm.master_id
                                and revision = gm.revision
                        )                                                                                                                                         date_of_death
                        ,
                        (
                            select
                                listagg(d_9_2_r_1b, ', ' on overflow truncate)
                            from
                                view_gom_e2br3_d_9_2_r x
                            where
                                    x.master_id = gm.master_id
                                and x.revision = gm.revision
                        )                                                                                                                                         death_cause_reported_llt
                        ,
                        (
                            select
                                listagg(d_9_4_r_1b, ', ' on overflow truncate)
                            from
                                view_gom_e2br3_d_9_4_r x
                            where
                                    x.master_id = gm.master_id
                                and x.revision = gm.revision
                        )                                                                                                                                         death_cause_determined_llt
                        ,
                        (
                            select
                                listagg(datasheet_name
                                        || ': '
                                        ||(
                                    select
                                        lv_charval1 a
                                    from
                                        gom_lv
                                    where
                                            lv_refid = 520
                                        and lv_numval1 = assessment
                                ), ', ' on overflow truncate)
                            from
                                gom_event_listedness x
                            where
                                    x.master_id = gm.master_id
                                and x.revision = gm.revision
                                and product_id = view_gom_e2br3_g_k.id
                                and event_id = view_gom_e2br3_e.id
                        )                                                                                                                                         datasheet_listedness
                        ,
                        /*Update for HLP-6216*/
                        (
                            select
                                listagg(ref_type
                                        || ': '
                                        || ref_id, ', ' on overflow truncate)
                            from
                                (
                                    select
                                        x.context ref_type,
                                        x.keyword ref_id
                                    from
                                        gom_process_master_x_keywords x
                                    where
                                            x.master_id = gm.master_id
                                        and x.context not in ( 'CLASSIFICATION', 'PREGNANT' )
                                        and x.score is null
                                    union
                                    select
                                        c_1_9_1_r_1 ref_type,
                                        c_1_9_1_r_2 ref_id
                                    from
                                        gom_e2br3_c_1_9_1_r
                                    where
                                            master_id = gm.master_id
                                        and revision = gm.revision
                                )
                        )                                                                                                                                         e2b_references
                        ,
                        g_k_8_r3_display_value                                                                                                                    g_k_8_drug_action_taken_r3
                        ,
                        e_i_7_r3_display_value                                                                                                                    e_i_7_event_outcome_r3
                    from
                        gom_process_master gm
                        left join gom_e2br3_c_5_1_r on gom_e2br3_c_5_1_r.master_id = gm.master_id
                                                       and gom_e2br3_c_5_1_r.revision = gm.revision
                                                       and c_5_1_r_2 = 'EU'
                        left join view_gom_e2br3_g_k on view_gom_e2br3_g_k.master_id = gm.master_id
                                                        and view_gom_e2br3_g_k.revision = gm.revision
                                                        and g_k_1 in ( 'Suspect', 'Drug Not Administered', 'Interacting' )
                        left join view_gom_e2br3_e on view_gom_e2br3_e.master_id = gm.master_id
                                                      and view_gom_e2br3_e.revision = gm.revision
                        left join view_gom_e2br3_d on view_gom_e2br3_d.master_id = gm.master_id
                                                      and view_gom_e2br3_d.revision = gm.revision
                        join view_gom_e2br3_c on view_gom_e2br3_c.master_id = gm.master_id
                                                 and view_gom_e2br3_c.revision = gm.revision
                        left join view_gom_e2br3_h on view_gom_e2br3_h.master_id = gm.master_id
                                                      and view_gom_e2br3_h.revision = gm.revision
                    where
                            nvl(gm.master_deactivated, 0) = 0
                        and gm.current_revision = 1
                        and gm.master_wf_id = 901
                ) main
/* If multiple causality assessments, then take max - that will result in worst case (Reasaonable possibility > Not Reasonable possibility) */
/* Determined causality - Default to determined if no causality source is defined */
                left join (
                    select
                        g_k_9_i_3_1a,
                        g_k_9_i_2_r_3,
                        g_k_9_i_2_r_listedness,
                        g_k_9_i_2_r_3_eu,
                        master_id,
                        revision,
                        product_id,
                        event_id,
                        ae_rechallenge,
                        ae_dechallenge
                    from
                        view_gom_e2br3_g_k_9_i
                    where
                        nvl(as_reported, 0) = 0
                ) view_gom_e2br3_g_k_9_i on main.prod_id = view_gom_e2br3_g_k_9_i.product_id
                                            and main.event_id = view_gom_e2br3_g_k_9_i.event_id
                                            and main.master_id = view_gom_e2br3_g_k_9_i.master_id
                                            and main.revision = view_gom_e2br3_g_k_9_i.revision 
/* Reported causality */
                left join (
                    select
                        g_k_9_i_3_1a,
                        g_k_9_i_2_r_3,
                        g_k_9_i_2_r_listedness,
                        g_k_9_i_2_r_3_eu,
                        master_id,
                        revision,
                        product_id,
                        event_id
                    from
                        view_gom_e2br3_g_k_9_i
                    where
                        as_reported = 1
                ) view_gom_e2br3_g_k_9_i_reported on main.prod_id = view_gom_e2br3_g_k_9_i_reported.product_id
                                                     and main.event_id = view_gom_e2br3_g_k_9_i_reported.event_id
                                                     and main.master_id = view_gom_e2br3_g_k_9_i_reported.master_id
                                                     and main.revision = view_gom_e2br3_g_k_9_i_reported.revision
        ) outermain;

