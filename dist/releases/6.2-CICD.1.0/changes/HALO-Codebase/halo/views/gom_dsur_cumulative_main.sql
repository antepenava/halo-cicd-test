-- liquibase formatted sql
-- changeset HALO:1764329011656 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_dsur_cumulative_main.sql
-- sqlcl_snapshot src/database/halo/views/gom_dsur_cumulative_main.sql:null:f82457e46d19e3f1b62229066b0445fcf86ebf22:create

create or replace force editionable view halo.gom_dsur_cumulative_main (
    soc,
    pt,
    product,
    imp,
    placebo,
    comparator,
    blinded
) as
    select 
  /* backup for aggr reports */
        e_i_2_1b_event_soc,
        e_i_2_1b_event_pt                                                       as pt,
        decode(g_k_2_5_blinded, 'Yes', 'Blinded', g_k_2_5_product)              as "Product",
        decode(g_k_2_5_blinded,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_2, product_id)) as imp,
        decode(g_k_2_5_blinded,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_3, product_id)) as placebo,
        decode(g_k_2_5_blinded,
               'Yes',
               0,
               gom_check_multi_val_lov(dsur_conf.child_char4000_4, product_id)) as comparator,
        decode(g_k_2_5_blinded, 'Yes', 1, 0)                                    as blinded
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
                e_i_7_event_outcome_r3,
                substance_id,
                substance_name,
                g_k_4_r_7_batch_no,
                reporter_name,
                patient_socialsec_number,
                past_drugs,
                c_3_2_sender,
                workflow_status,
                nullification_amendment,
                completion_date,
                reported_drug_name,
                patient_initials,
                reporter_title,
                reporter_organization,
                reporter_department,
                reporter_street,
                reporter_city,
                reporter_postcode,
                reporter_state,
                reporter_phone,
                reporter_countrycode,
                reporter_qualification,
                references,
                c_1_8_1_case_number,
                drug_name_override,
                c_3_1_sender_type,
                product_group,
                title,
                case_contains_susar,
                reporter_speciality,
                substance_group_name,
                c_1_8_2_first_sender,
                reporter_organization_number,
                event_adjudication_result,
                ring_and_messmer_grade
            from
                (
                    select
                        case
                            when exists (
                                select
                                    1
                                from
                                    gom_process_master_x_keywords x
                                where
                                        x.master_id = main.master_id
                                    and context in ( 'CLASSIFICATION', 'TAG' )
                                    and keyword = 'SUSAR'
                            ) then
                                'Yes'
                            else
                                'No'
                        end                                                                    case_contains_susar,
                        main.master_id,
                        main.c_1_1_case_number,
                        main.c_1_3_source,
                        main.c_1_5_case_receive_date,
                        main.c_1_4_case_receipt_date,
                        main.c_5_4_study_type,
                        main.c_5_3_study_id,
                        main.c_5_1_r_1_eudract_no,
                        main.case_ser_calculated,
                        decode(main.e_i_3_2_event_seriousness, null, 'Non-serious', 'Serious') evt_ser_calculated,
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
                        view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_listedness                          g_k_9_i_event_listedness,
                        view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3                                   g_k_9_i_event_causality,
                        view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3                          g_k_9_i_event_causality_reported,
                        case
                            when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                                 or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                                'Reasonable possibility'
                            when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 2
                                 or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 2 then
                                'No reasonable possibility'
                            else
                                ''
                        end                                                                    g_k_9_i_event_causality_worst_case,
                        case
                            when e_i_3_2_event_seriousness is not null
                                 and ( view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                                       or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 )
                                 and view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_listedness = 'Unlisted' then
                                '*'
                            else
                                ' '
                        end                                                                    susar,
                        view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a
                        || ' '
                        || view_gom_e2br3_g_k_9_i.g_k_9_i_3_1b                                 g_k_9_i_drug_adm_to_event_interval,
                        dbms_lob.substr(main.h_4_company_comment, 2000)                        h_4_company_comment,
                        view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu                                g_k_9_i_2_r_3_eu_causality,
                        view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu                       g_k_9_i_2_r_3_eu_reported_causality,
                        case
                            when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                                 or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                                1
                            when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 2
                                 or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 2 then
                                2
                            else
                                null
                        end                                                                    g_k_9_i_2_r_3_eu_worst_causality,
                        main.e_i_3_2a                                                          e_i_3_2a_serious_death,
                        main.e_i_3_2b                                                          e_i_3_2b_serious_lt,
                        main.e_i_3_2c                                                          e_i_3_2c_serious_hosp,
                        main.e_i_3_2d                                                          e_i_3_2d_serious_disabling,
                        main.e_i_3_2e                                                          e_i_3_2e_serious_congenital_anomaly,
                        main.e_i_3_2f                                                          e_i_3_2f_other,
                        main.llt_code                                                          event_llt_code,
                        main.pt_code                                                           event_pt_code,
                        main.revision,
                        main.invalid_types                                                     invalid_types,
                        (
                            select
                                listagg(llt.llt_name
                                        || ' ('
                                        || llt.pt_code
                                        || ')', '; ' on overflow truncate)
                            from
                                     gom_e2br3_g_k_7_r r
                                join meddra_low_level_term llt on r.g_k_7_r_2b = llt.llt_code
                                                                  and to_char((
                                    select
                                        lv_charval2
                                    from
                                        gom_lv
                                    where
                                            lv_refid = 45
                                        and lv_charval1 = 'Dictionaries'
                                        and lv_charval3 = 'MedDRA version'
                                )) = to_char(llt.meddra_version)
                                                                  and llt.language_code = 'EN'   -- Checked
                            where
                                    r.master_id = main.master_id
                                and r.revision = main.revision
                                and r.product_id = main.prod_id
                        )                                                                      coded_indication,
                        view_gom_e2br3_g_k_9_i.ae_dechallenge                                  ae_dechallenge,
                        view_gom_e2br3_g_k_9_i.ae_rechallenge                                  ae_rechallenge,
                        (
                            select
                                listagg(r.g_k_4_r_7, '; ' on overflow truncate)
                            from
                                view_gom_e2br3_g_k_4_r r
                            where
                                    r.master_id = main.master_id
                                and r.revision = main.revision
                                and r.product_id = main.prod_id
                        )                                                                      lot_no,
                        main.hlt_name                                                          event_hlt_name,
                        main.hlgt_name                                                         event_hlgt_name,
                        main.narrative,
                        main.pregnant,
                        main.medical_history_pt                                                medical_history,
                        main.event_duration,
                        main.medically_confirmed,
                        main.event_onset_latency,
                        main.medical_history_hlt                                               medical_history_hlt,
                        main.medical_history_hlgt                                              medical_history_hlgt,
                        main.g_k_1_product_role,
                        main.classifications,
                        main.date_of_death,
                        main.death_cause_reported_llt,
                        main.death_cause_determined_llt,
                        main.datasheet_listedness,
                        main.event_id,
                        main.prod_id,
                        main.e2b_references,
                        main.g_k_8_drug_action_taken_r3,
                        main.e_i_7_event_outcome_r3,
                        main.substance_id,
                        main.substance_name,
                        main.g_k_4_r_7_batch_no,
                        (
                            select
                                listagg(trim(c_2_r_1_2
                                             || ' '
                                             || c_2_r_1_3
                                             || ' ' || c_2_r_1_4)
                                        || decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_name,
                        main.patient_socialsec_number,
                        main.c_3_2_sender,
                        (
                            select
                                listagg(d_8_r_1, ', ' on overflow truncate)
                            from
                                gom_e2br3_d_8_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      past_drugs,
                        workflow_status,
                        nullification_amendment,
                        completion_date,
                        reported_drug_name,
                        patient_initials,
                        (
                            select
                                listagg(c_2_r_1_1
                                        || nvl2(c_2_r_1_1,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_title,
                        (
                            select
                                listagg(c_2_r_2_1
                                        || nvl2(c_2_r_2_1,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_organization,
                        (
                            select
                                listagg(c_2_r_2_2
                                        || nvl2(c_2_r_2_2,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_department,
                        (
                            select
                                listagg(c_2_r_2_3
                                        || nvl2(c_2_r_2_3,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_street,
                        (
                            select
                                listagg(c_2_r_2_4
                                        || nvl2(c_2_r_2_4,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_city,
                        (
                            select
                                listagg(c_2_r_2_6
                                        || nvl2(c_2_r_2_6,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_postcode,
                        (
                            select
                                listagg(c_2_r_2_5
                                        || nvl2(c_2_r_2_5,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_state,
                        (
                            select
                                listagg(c_2_r_2_7
                                        || nvl2(c_2_r_2_7,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_phone,
                        (
                            select
                                listagg(c_2_r_3
                                        || nvl2(c_2_r_3,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_countrycode,
                        (
                            select
                                listagg((
                                    select
                                        lv_charval1
                                    from
                                        gom_lv
                                    where
                                            lv_refid = 507
                                        and lv_numval1 = c_2_r_4
                                )
                                        || nvl2(c_2_r_4,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_qualification,
                        (
                            select
                                listagg(nvl2(c_1_9_1_r_1, c_1_9_1_r_1 || ': ', '')
                                        || c_1_9_1_r_2,
                                        ', ')
                            from
                                gom_e2br3_c_1_9_1_r r
                            where
                                    r.master_id = main.master_id
                                and r.revision = main.revision
                        )                                                                      as references,
                        c_1_8_1_case_number,
                        drug_name_override,
                        c_3_1_sender_type,
                        (
                            select
                                max(x.master_title)
                            from
                                gom_process_master x
                            where
                                    x.master_id = product_group_id
                                and current_revision = 1
                        )                                                                      product_group,
                        main.master_title                                                      title,
                        (
                            select
                                listagg(speciality
                                        || nvl2(speciality,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_speciality,
                        main.substance_group_name,
                        main.c_1_8_2_first_sender,
                        (
                            select
                                listagg(organization_number
                                        || nvl2(organization_number,
                                                decode(c_2_r_5, 1, ' (PRIMARY)', ''),
                                                ''),
                                        ', ')
                            from
                                gom_e2br3_c_2_r
                            where
                                    master_id = main.master_id
                                and revision = main.revision
                        )                                                                      reporter_organization_number,
                        (
                            select
                                child_char255_1
                            from
                                gom_process_child gc
                            where
                                    main.master_id = gc.child_id
                                and main.revision = gc.child_revision
                        )                                                                      as event_adjudication_result,
                        (
                            select
                                child_char255_2
                            from
                                gom_process_child gc
                            where
                                    main.master_id = gc.child_id
                                and main.revision = gc.child_revision
                        )                                                                      as ring_and_messmer_grade
                    from 
/* MAIN SELECT */
                        (
                            select
                                gm.master_id                                                                                                                              master_id
                                ,
                                gm.master_title                                                                                                                           master_title
                                ,
                                c_1_1                                                                                                                                     c_1_1_case_number
                                ,
                                c_1_8_1                                                                                                                                   c_1_8_1_case_number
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
                                                pi.product_name_variation_display
                                            from
                                                     halo.map_reported_term m
                                                join halo.mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                                            where
                                                m.map_reported_term_id = view_gom_e2br3_g_k.map_reported_term_id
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
                                        and (
                                            select
                                                lv_charval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 45
                                                and lv_charval1 = 'Dictionaries'
                                                and lv_charval3 = 'MedDRA version'
                                        ) = pt.meddra_version
                                        and pt.language_code = 'EN'   -- Checked
                                )                                                                                                                                         e_i_2_1b_event_pt
                                ,
                                trim(both ',' from trim(both ' ' from decode(e_i_3_2a, 'Yes', ' Results in Death,', '')
                                                                      || decode(e_i_3_2b, 'Yes', ' Life Threatening,', '')
                                                                      || decode(e_i_3_2c, 'Yes', ' Caused / Prolonged Hospitalisation,'
                                                                      , '')
                                                                      || decode(e_i_3_2d, 'Yes', ' Disabling / Incapacitating,', '')
                                                                      || decode(e_i_3_2e, 'Yes', ' Congenital Anomaly / Birth Defect,'
                                                                      , '') || decode(e_i_3_2f, 'Yes', ' Other Medically Important Condition,'
                                                                      , ''))) as e_i_3_2_event_seriousness,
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
                                        and (
                                            select
                                                lv_charval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 45
                                                and lv_charval1 = 'Dictionaries'
                                                and lv_charval3 = 'MedDRA version'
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
                                        and (
                                            select
                                                lv_charval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 45
                                                and lv_charval1 = 'Dictionaries'
                                                and lv_charval3 = 'MedDRA version'
                                        ) = hlt.meddra_version
                                        and hlt.language_code = 'EN'   -- Checked
                                )                                                                                                                                         hlt_name
                                ,
                                dbms_lob.substr(view_gom_e2br3_h.h_1, 3900)                                                                                               narrative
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
                                                                    and (
                                            select
                                                lv_charval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 45
                                                and lv_charval1 = 'Dictionaries'
                                                and lv_charval3 = 'MedDRA version'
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
                                                                         and (
                                            select
                                                lv_charval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 45
                                                and lv_charval1 = 'Dictionaries'
                                                and lv_charval3 = 'MedDRA version'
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
                                                                           and (
                                            select
                                                lv_charval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 45
                                                and lv_charval1 = 'Dictionaries'
                                                and lv_charval3 = 'MedDRA version'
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
                                ,
                                (
                                    select
                                        listagg(ing.mpd_substance_id, ':') substance_id
                                    from
                                             view_products p
                                        join mpd_mp        mp on mp.master_id = p.product_id
                                                          and mp.revision = p.revision
                                        join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                                        join mpd_mp_pp_ing ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                    where
                                        p.product_id = view_gom_e2br3_g_k.product_id
                                )                                                                                                                                         substance_id
                                ,
                                (
                                    select
                                        listagg(sub.substance_preferred_name, ':' on overflow truncate) substance_name
                                    from
                                             view_products p
                                        join mpd_mp        mp on mp.master_id = p.product_id
                                                          and mp.revision = p.revision
                                        join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                                        join mpd_mp_pp_ing ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                        join mpd_substance sub on sub.mpd_substance_id = ing.mpd_substance_id
                                    where
                                        p.product_id = view_gom_e2br3_g_k.product_id
                                )                                                                                                                                         substance_name
                                ,
                                (
                                    select
                                        listagg(sgm.master_title, ': ' on overflow truncate)
                                    from
                                             map_reported_term map
                                        join mpd_pi_link_mp                l on l.mpd_pi_id = map.mpd_pi_id
                                                                 and l.nullified_date is null
                                        join mpd_mp mp
                                        join gom_process_master            mpm on mpm.master_id = mp.master_id
                                                                       and mpm.revision = mp.revision
                                                                       and mpm.current_revision = 1
                                                                       and mpm.master_deactivated = 0 on mp.mpd_mp_id = l.mpd_mp_id
                                        join mpd_mp_pp                     pp on pp.mpd_mp_id = mp.mpd_mp_id
                                        join mpd_mp_pp_ing                 ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                        join mpd_substance                 s on s.mpd_substance_id = ing.mpd_substance_id
                                        join mpd_substance_group_substance sgs on sgs.mpd_substance_id = s.mpd_substance_id
                                        join mpd_substance_group           sg on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                                        join gom_process_master            sgm on sgm.master_id = sg.master_id
                                                                       and sgm.revision = sg.revision
                                                                       and sgm.master_deactivated = 0
                                    where
                                        map.map_reported_term_id = view_gom_e2br3_g_k.map_reported_term_id
                                )                                                                                                                                         substance_group_name
                                , 
                        /* HLP-7422 */
                                (
                                    select
                                        listagg(g_k_4_r_7, ', ' on overflow truncate)
                                    from
                                        view_gom_e2br3_g_k_4_r
                                    where
                                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                                )                                                                                                                                         g_k_4_r_7_batch_no
                                ,
                                view_gom_e2br3_d.patient_socialsec_number,
                                view_gom_e2br3_c.c_3_2_sender,
                                case
                                    when gm.master_workflow_complete = 1
                                         and nvl(gm.master_deactivated, 0) != 1 then
                                        'COMPLETED'
                                    when nvl(master_deactivated, 0) = 1 then
                                        'NULLIFIED'
                                    else
                                        (
                                            select
                                                ( wf_task_name )
                                            from
                                                gom_wf_tasks
                                            where
                                                wf_task_id = (
                                                    select
                                                        ( wf_task_instance_taskid )
                                                    from
                                                        gom_wf_task_instance
                                                    where
                                                            nvl(wf_task_instance_completed, 0) != 1
                                                        and wf_task_processrecordid = gm.master_id
                                                )
                                        )
                                end                                                                                                                                       as
                                workflow_status,
                                view_gom_e2br3_c.c_1_11_1                                                                                                                 nullification_amendment
                                ,
                                case
                                    when gm.master_workflow_complete = 1 then
                                        (
                                            select
                                                wf_task_instance_completedtime
                                            from
                                                gom_wf_task_instance
                                            where
                                                    wf_task_instance_wfcomplete = 1
                                                and wf_task_processrecordid = gm.master_id
                                                and process_record_revision = gm.revision
                                        )
                                    else
                                        null
                                end                                                                                                                                       completion_date
                                ,
                                view_gom_e2br3_g_k.g_k_2_2                                                                                                                reported_drug_name
                                ,
                                view_gom_e2br3_d.d_1                                                                                                                      patient_initials
                                ,
                                view_gom_e2br3_g_k.drug_name_override,
                                view_gom_e2br3_c.c_3_1                                                                                                                    c_3_1_sender_type
                                ,
                                (
                                    select
                                        max(x.master_id)
                                    from
                                             gom_process_master_linked_records x
                                        join gom_process_master m on m.master_id = x.master_id
                                                                     and m.master_deactivated = 0
                                    where
                                        x.linked_master_id = view_gom_e2br3_g_k.product_id
                                )                                                                                                                                         product_group_id
                                ,
                                view_gom_e2br3_c.c_1_8_2                                                                                                                  c_1_8_2_first_sender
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
                                and gm.master_wf_id = 901
                        ) main
                        left join ( (
                            select
                                g_k_9_i_3_1a,
                                g_k_9_i_3_1b,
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
                                as_determined = 1
                            order by
                                g_k_9_i_2_r_3_eu desc nulls last
                        ) ) view_gom_e2br3_g_k_9_i on main.prod_id = view_gom_e2br3_g_k_9_i.product_id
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
                ) outermain
            where
                exists (
                    select
                        1
                    from
                        halo.func_report_list_criteria_aggr(
                            v('P119_MASTER_ID'),
                            1
                        ) arm
                    where
                            arm.master_id = outermain.master_id
                        and arm.revision = outermain.revision
                        and arm.product_id = outermain.prod_id
                        and arm.event_id = outermain.event_id
                )
        )
            /* Get configuration from current record */
        left join halo.gom_process_child dsur_conf on dsur_conf.child_current_revision = 1
                                                      and dsur_conf.page_id = 143
                                                      and dsur_conf.child_id = v('P119_MASTER_ID');

