-- liquibase formatted sql
-- changeset HALO:1764329050019 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_e2f_line_listing_v1.sql
-- sqlcl_snapshot src/database/halo/views/view_e2f_line_listing_v1.sql:null:e400e53eafa74389fe4ee628b6991c466496f8ed:create

create or replace force editionable view halo.view_e2f_line_listing_v1 (
    json
) as
    with event_product as (
        select distinct
            main.incident_master_id,
            main.record_revision,
            main.incident_sender_unique_report_id,
            main.incident_drug_coded_name_mpid,
            main.incident_drug_coded_name,
            main.incident_drug_reported_name,
            main.incident_study_number,
            main.incident_event_meddra_soc_d,
            main.incident_event_meddra_pt_d,
            main.incident_event_meddra_llt_d, --Updated as part of HLP-12204
            main.incident_event_start_date,
            main.incident_event_stop_date,
            main.incident_drug_dosage_admin_start_end_date_distinct_d,
            main.incident_drug_administration_duration_d,
            main.incident_drug_event_assessment_result_worsecase_d,
            main.incident_event_outcome,
            main.incident_drug_event_listedness_primary,
            main.entity_id,
            main.incident_event_id,
            main.record_revision_deactivated,
            main.incident_product_sort_order,
            main.incident_event_intensity,
            main.incident_drug_dosage_roa_text,
            main.incident_drug_dosage_roa_code_id_distinct,
            main.incident_drug_dose_interval_distinct_d,
            main.incident_drug_dose_distinct_d,
            main.incident_drug_role,
            main.incident_patient_investigation_id,
            main.incident_patient_gender,
            main.incident_patient_age,
            main.incident_patient_age_unit, -- Added column for age unit
            main.incident_event_country_occurred,
            main.incident_first_receipt_date,
            main.incident_latest_receipt_date,
            main.incident_report_type,
            main.incident_event_sort_order
        from
                 icsr_event_product_line main
            inner join halo.func_report_list_criteria_aggr(to_number(v('P119_MASTER_ID')),
                                                           1,
                                                           1) fun on fun.master_id = main.incident_master_id
                                                                     and fun.revision = main.record_revision
                                                                     and fun.product_id = main.incident_product_id
                                                                     and fun.event_id = main.incident_event_id
        where
            upper(main.record_revision_deactivated) = 'NO'
    )
    select
            json_object(
                'C_1_1_CASE_NUMBER' value nvl(c_1_1_case_number, 'UNK'),
                        'C_1_3_SOURCE' value nvl(c_1_3_source, 'UNK'),
                        'E_I_3_2_EVENT_SERIOUSNESS' value nvl(
                    ltrim((
                        case
                            when temp_2a = 1 then
                                'Results in Death'
                            else
                                ''
                        end
                        ||
                        case
                            when temp_2b = 1 then
                                '; Life Threatening'
                            else
                                ''
                        end
                        ||
                        case
                            when temp_2c = 1 then
                                '; Caused / Prolonged Hospitalisation'
                            else
                                ''
                        end
                        ||
                        case
                            when temp_2d = 1 then
                                '; Disabling / Incapacitating'
                            else
                                ''
                        end
                        ||
                        case
                            when temp_2e = 1 then
                                '; Congenital Anomaly / Birth Defect'
                            else
                                ''
                        end
                        ||
                        case
                            when temp_2f = 1 then
                                '; Other Medically Important Condition'
                            else
                                ''
                        end
                    ), ';'),
                    'UNK'
                ),
                        'C_1_5_CASE_RECEIVE_DATE' value nvl(c_1_5_case_receive_date, 'UNK'),
                        'C_1_4_CASE_RECEIPT_DATE' value nvl(c_1_4_case_receipt_date, 'UNK'),
                        'C_5_3_STUDY_ID' value nvl(c_5_3_study_id, 'UNK'),
                        'D_1_4_PATIENT_SUBJ_NUMBER' value nvl(d_1_4_patient_subj_number, 'UNK'),
                        'E_I_9_COUNTRY' value nvl(e_i_9_country, 'UNK'),
                        'PATIENT_AGE' value nvl(patient_age, 'UNK'),
                        'D_5_PATIENT_SEX' value nvl(d_5_patient_sex, 'UNK'),
                        'G_K_2_5_PRODUCT' value nvl(g_k_2_5_product, 'UNK'),
                        'G_K_4_R_PRODUCT_DOSE' value nvl(g_k_4_r_product_dose, 'UNK'),
                        'G_K_4_R_PRODUCT_FREQ' value nvl(g_k_4_r_product_freq, 'UNK'),
                        'G_K_4_R_PRODUCT_ROUTE' value nvl(g_k_4_r_product_route, 'UNK'),
                        'G_K_4_R_TREATMENT_DATES' value nvl(g_k_4_r_treatment_dates, 'UNK'),
                        'G_K_4_R_TREATMENT_DURATION' value nvl(g_k_4_r_treatment_duration, 'UNK'),
                        'E_I_4_EVENT_ONSET_DATE' value nvl(e_i_4_event_onset_date, 'UNK'),
                        'E_I_5_EVENT_STOP_DATE' value nvl(e_i_5_event_stop_date, 'UNK'),
                        'E_I_INTENSITY' value nvl(e_i_intensity, 'UNK'),
                        'G_K_9_I_EVENT_CAUSALITY_WORST_CASE' value nvl(g_k_9_i_event_causality_worst_case, 'UNK'),
                        'G_K_9_I_EVENT_LISTEDNESS' value nvl(g_k_9_i_event_listedness, 'UNK'),
                        'E_I_2_1B_EVENT_LLT' value nvl(e_i_2_1b_event_llt, 'UNK'), --Updated as part of HLP-12204
                        'E_I_2_1B_EVENT_PT' value nvl(e_i_2_1b_event_pt, 'UNK'),
                        'E_I_2_1B_EVENT_SOC' value nvl(e_i_2_1b_event_soc, 'UNK'),
                        'E_I_7_EVENT_OUTCOME' value nvl(e_i_7_event_outcome, 'UNK')
            )
        as json
    from
        (
            select
                iepl.incident_master_id,
                listagg(distinct incident_sender_unique_report_id, ';')  as c_1_1_case_number,
                listagg(distinct incident_report_type, ';')              as c_1_3_source,
                max(
                    case
                        when upper(gee.e_i_3_2a) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                        as temp_2a,
                max(
                    case
                        when upper(gee.e_i_3_2b) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                        as temp_2b,
                max(
                    case
                        when upper(gee.e_i_3_2c) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                        as temp_2c,
                max(
                    case
                        when upper(gee.e_i_3_2d) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                        as temp_2d,
                max(
                    case
                        when upper(gee.e_i_3_2e) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                        as temp_2e,
                max(
                    case
                        when upper(gee.e_i_3_2f) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                        as temp_2f,
                listagg(distinct incident_latest_receipt_date, ';')      as c_1_5_case_receive_date,
                listagg(distinct incident_first_receipt_date, ';')       as c_1_4_case_receipt_date,
                listagg(distinct incident_study_number, ';')             as c_5_3_study_id,
                listagg(distinct incident_patient_investigation_id, ';') as d_1_4_patient_subj_number,
                listagg(distinct incident_event_country_occurred, ';')   as e_i_9_country,
                listagg(distinct incident_patient_age
                                 || ' '
                                 || incident_patient_age_unit, ';')                       as patient_age, -- Concatenating age and unit
                listagg(distinct incident_patient_gender, ';')           as d_5_patient_sex,
                listagg(distinct
                    case
                        when upper(incident_drug_role) = 'SUSPECT' then
                                case
                                    when incident_drug_coded_name_mpid is not null then
                                        incident_drug_coded_name_mpid
                                    when incident_drug_coded_name is not null then
                                        incident_drug_coded_name
                                    when incident_drug_reported_name is not null then
                                        incident_drug_reported_name
                                end
                        else
                            null
                    end,
                    ';')                                             as g_k_2_5_product,
                listagg(distinct decode(incident_product_sort_order, 1, incident_drug_dose_distinct_d, null),
                                 ';') within group(
                order by
                    incident_product_sort_order
                )                                                        as g_k_4_r_product_dose,
                listagg(distinct decode(incident_product_sort_order, 1, incident_drug_dose_interval_distinct_d, null),
                                 ';')                                             as g_k_4_r_product_freq,
                listagg(distinct
                    case
                        when incident_product_sort_order = 1 then
                                case
                                    when incident_drug_dosage_roa_code_id_distinct is not null then
                                        incident_drug_dosage_roa_code_id_distinct
                                    when incident_drug_dosage_roa_text is not null then
                                        incident_drug_dosage_roa_text
                                end
                        else
                            null
                    end, ';')                                                   as g_k_4_r_product_route,
                listagg(distinct decode(incident_product_sort_order, 1, incident_drug_dosage_admin_start_end_date_distinct_d, null),
                                 ';')                                             as g_k_4_r_treatment_dates,
                listagg(distinct decode(incident_product_sort_order, 1, incident_drug_administration_duration_d, null),
                                 ';')                                             as g_k_4_r_treatment_duration,
                min(incident_event_start_date)                           as e_i_4_event_onset_date,
                max(incident_event_stop_date)                            as e_i_5_event_stop_date,
                listagg(distinct incident_event_intensity, ';') within group(
                order by
                    incident_event_sort_order
                )                                                        as e_i_intensity,
                listagg(distinct incident_drug_event_assessment_result_worsecase_d, ';') within group(
                order by
                    incident_product_sort_order
                )                                                        as g_k_9_i_event_causality_worst_case,
                listagg(distinct(incident_drug_event_listedness_primary), ';'
       --DISTINCT DECODE(INCIDENT_PRODUCT_SORT_ORDER,1,INCIDENT_DRUG_EVENT_LISTEDNESS_PRIMARY,NULL),';' change as part of HLP-12248
                ) within group(
                order by
                    incident_product_sort_order
                )                                                        as g_k_9_i_event_listedness,
                listagg(distinct incident_event_meddra_llt_d, ';') within group(
                order by
                    incident_event_sort_order
                )                                                        as e_i_2_1b_event_llt, --Updated as part of HLP-12204
                listagg(distinct incident_event_meddra_pt_d, ';') within group(
                order by
                    incident_event_sort_order
                )                                                        as e_i_2_1b_event_pt,
                listagg(distinct incident_event_meddra_soc_d, ';') within group(
                order by
                    incident_event_sort_order
                )                                                        as e_i_2_1b_event_soc,
                listagg(distinct incident_event_outcome, ';') within group(
                order by
                    incident_event_sort_order
                )                                                        as e_i_7_event_outcome
            from
                     event_product iepl
                inner join gom_e2br3_e gee on iepl.incident_master_id = gee.master_id
                                              and iepl.record_revision = gee.revision
                                              and iepl.entity_id = gee.entity_id
                                              and iepl.incident_event_id = gee.id
            group by
                iepl.incident_master_id
        )
    order by
        incident_master_id;

