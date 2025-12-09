-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950446 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_event.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_event.sql:null:c3afdb3b3668bbad4acffd4100db1c1f48f54065:create

create or replace force editionable view interface_datamart.vw_adr_event (
    adr_event_id,
    master_id,
    revision,
    seq_num,
    sort_order,
    e_i_1_1a,
    e_i_1_1b,
    e_i_1_1b_decode,
    e_i_1_2,
    e_i_2_1a,
    e_i_2_1b,
    e_i_2_1b_decode,
    e_i_2_1b_soc_code,
    e_i_2_1b_hlgt_code,
    e_i_2_1b_hlt_code,
    e_i_2_1b_pt_code,
    e_i_3_1,
    e_i_3_1_decode,
    e_i_3_2a,
    e_i_3_2a_decode,
    e_i_3_2b,
    e_i_3_2b_decode,
    e_i_3_2c,
    e_i_3_2c_decode,
    e_i_3_2d,
    e_i_3_2d_decode,
    e_i_3_2e,
    e_i_3_2e_decode,
    e_i_3_2f,
    e_i_3_2f_decode,
    e_i_4,
    e_i_5,
    e_i_6a,
    e_i_6b,
    e_i_6b_decode,
    e_i_7,
    e_i_7_decode,
    e_i_8,
    e_i_8_decode,
    e_i_9,
    e_i_9_decode,
    e_i_intensity,
    e_i_intensity_local,
    e_i_onset_latency,
    e_i_onset_latency_local,
    meddra_version_override,
    uuid,
    treatment_possible_flag,
    treatment_possible_flag_decode,
    treatment_description_text,
    treatment_description_text_local,
    seriousnessmild,
    seriousnessmild_decode,
    seriousnessuncomfortable,
    seriousnessuncomfortable_decode,
    seriousnessaffectlifestyle,
    seriousnessaffectlifestyle_decode,
    alert_term,
    alert_term_decode,
    always_serious_term,
    always_serious_term_decode,
    sequelae_freetext,
    sequelae_freetext_local,
    is_infection,
    dev_imdrf_code_missing,
    dev_corona_confirmed_flag,
    dev_covid_test_confirmed_flag,
    dev_covid_test_details,
    dev_injury_status,
    dev_summary_flag,
    dev_summary_count,
    dev_event_procedure_type,
    dev_breast_capsulectomy_flag,
    dev_remedial_action,
    dev_malfunction_flag,
    dev_seriousness_flag,
    dev_incident_classification,
    dev_mw_report_type,
    dev_receipt_date,
    dev_remedial_action_hcf,
    dev_adv_event_flag,
    dev_event_desc,
    dev_event_desc_local,
    last_modified_date,
    source_rowid
) as
    select
        src.id                              as adr_event_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.sort_order,
        src.e_i_1_1a,
        src.e_i_1_1b,
        (
            select
                lk.language
                || ' ('
                || lk.iso2
                || ')'
            from
                halo.view_languages lk   -- Exception: use View in HALO
            where
                lk.iso2 = src.e_i_1_1b
        )                                   as e_i_1_1b_decode,
        src.e_i_1_2,
        src.e_i_2_1a,
        src.e_i_2_1b,
        (
            select
                vw.llt_name
            from
                halodb.vw_meddra_low_level_term vw
            where
                    vw.llt_code = src.e_i_2_1b
                and vw.meddra_version = 26
                and vw.language_code = 'EN'
        )                                   as e_i_2_1b_decode,
        src.e_i_2_1b_soc_code,
        src.e_i_2_1b_hlgt_code,
        src.e_i_2_1b_hlt_code,
        src.e_i_2_1b_pt_code,
        src.e_i_3_1,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 518
                and lk.lv_numval1 = src.e_i_3_1
        )                                   as e_i_3_1_decode,
        src.e_i_3_2a,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_3_2a
        )                                   as e_i_3_2a_decode,
        src.e_i_3_2b,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_3_2b
        )                                   as e_i_3_2b_decode,
        src.e_i_3_2c,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_3_2c
        )                                   as e_i_3_2c_decode,
        src.e_i_3_2d,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_3_2d
        )                                   as e_i_3_2d_decode,
        src.e_i_3_2e,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_3_2e
        )                                   as e_i_3_2e_decode,
        src.e_i_3_2f,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_3_2f
        )                                   as e_i_3_2f_decode,
        src.e_i_4,
        src.e_i_5,
        src.e_i_6a,
        src.e_i_6b,
        nvl((
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 516
                and lk.lv_charval1 = src.e_i_6b
        ), src.e_i_6b)                      as e_i_6b_decode,
        src.e_i_7,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 519
                and lk.lv_numval1 = src.e_i_7
        )                                   as e_i_7_decode,
        src.e_i_8,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.e_i_8
        )                                   as e_i_8_decode,
        src.e_i_9,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                halo.view_territories vw   -- Exception: use View in HALO
            where
                vw.iso2char = src.e_i_9
        )                                   as e_i_9_decode,
        src.e_i_intensity,
        src.e_i_intensity_local,   -- B5
        src.e_i_onset_latency,
        src.e_i_onset_latency_local,   -- B5
        src.meddra_version_override,
        src.uuid,
        src.treatment_possible_flag,
        decode(treatment_possible_flag, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as treatment_possible_flag_decode,
        src.treatment_description_text,
        src.treatment_description_text_local,   -- B5
        src.seriousnessmild,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.seriousnessmild
        )                                   as seriousnessmild_decode,
        src.seriousnessuncomfortable,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.seriousnessuncomfortable
        )                                   as seriousnessuncomfortable_decode,
        src.seriousnessaffectlifestyle,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.seriousnessaffectlifestyle
        )                                   as seriousnessaffectlifestyle_decode,
        src.alert_term,
        decode(alert_term, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as alert_term_decode,
        src.always_serious_term,
        decode(always_serious_term, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as always_serious_term_decode,
        src.sequelae_freetext,
        src.sequelae_freetext_local,   -- B5
        src.is_infection,   -- B2
        src.dev_imdrf_code_missing,   -- B5 ("Added 6.0 Combo")
        src.dev_corona_confirmed_flag,   -- B5 ("Added 6.0 Combo")
        src.dev_covid_test_confirmed_flag,   -- B5 ("Added 6.0 Combo")
        src.dev_covid_test_details,   -- B5 ("Added 6.0 Combo")
        src.dev_injury_status,   -- B5 ("Added 6.0 Combo")
        src.dev_summary_flag,   -- B5 ("Added 6.0 Combo")
        src.dev_summary_count,   -- B5 ("Added 6.0 Combo")
        src.dev_event_procedure_type,   -- B5 ("Added 6.0 Combo")
        src.dev_breast_capsulectomy_flag,   -- B5
        src.dev_remedial_action,   -- B5 ("Added 6.0 Combo")
        src.dev_malfunction_flag,   -- B5 ("Added 6.0 Combo")
        src.dev_seriousness_flag,   -- B5 ("Added 6.0 Combo")
        src.dev_incident_classification,   -- B5 ("Added 6.0 Combo")
        src.dev_mw_report_type,   -- B5 ("Added 6.0 Combo")
        src.dev_receipt_date,   -- B5 ("Added 6.0 Combo")
        src.dev_remedial_action_hcf,   -- B5 ("Added 6.0 Combo")
        src.dev_adv_event_flag,   -- B5 ("Added 6.0 Combo")
        src.dev_event_desc,   -- B8
        src.dev_event_desc_local,   -- B8
        src.last_modified_date,
        src.rowid                           as source_rowid
    from
        halodb.vw_gom_e2br3_e src;

