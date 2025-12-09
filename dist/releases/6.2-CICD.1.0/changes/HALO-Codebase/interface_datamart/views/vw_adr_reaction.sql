-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329953144 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_reaction.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_reaction.sql:null:e00b0e4b3b98d0ac86c40c32472a810eeec1f891:create

create or replace force editionable view interface_datamart.vw_adr_reaction (
    id,
    revision,
    master_id,
    seq_num,
    sort_order,
    e_i_1_1a,
    e_i_1_1b,
    e_i_1_2,
    e_i_2_1a,
    e_i_2_1b,
    e_i_2_1b_soc_code,
    e_i_2_1b_hlgt_code,
    e_i_2_1b_hlt_code,
    e_i_2_1b_pt_code,
    e_i_3_1,
    e_i_3_2a,
    e_i_3_2b,
    e_i_3_2c,
    e_i_4,
    e_i_5,
    e_i_6a,
    e_i_6b,
    e_i_7,
    e_i_8,
    e_i_3_2d,
    e_i_3_2e,
    e_i_3_2f,
    e_i_9,
    e_i_intensity,
    e_i_intensity_local,
    e_i_onset_latency,
    e_i_onset_latency_local,
    meddra_version_override,
    uuid,
    treatment_possible_flag,
    treatment_description_text,
    treatment_description_text_local,
    seriousnessmild,
    seriousnessuncomfortable,
    seriousnessaffectlifestyle,
    alert_term,
    always_serious_term,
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
    last_modified_date
) as
    select
        src.id,
        src.revision,
        src.master_id,
        src.seq_num,
        src.sort_order,
        src.e_i_1_1a,
        src.e_i_1_1b,
        src.e_i_1_2,
   --SRC.E_I_1_2_LOCAL,   -- B5   -- Dropped in B8
        src.e_i_2_1a,
        src.e_i_2_1b,
        src.e_i_2_1b_soc_code,
        src.e_i_2_1b_hlgt_code,
        src.e_i_2_1b_hlt_code,
        src.e_i_2_1b_pt_code,
        src.e_i_3_1,
        src.e_i_3_2a,
        src.e_i_3_2b,
        src.e_i_3_2c,
        src.e_i_4,
        src.e_i_5,
        src.e_i_6a,
        src.e_i_6b,
        src.e_i_7,
        src.e_i_8,
        src.e_i_3_2d,
        src.e_i_3_2e,
        src.e_i_3_2f,
        src.e_i_9,
        src.e_i_intensity,
        src.e_i_intensity_local,   -- B5
        src.e_i_onset_latency,
        src.e_i_onset_latency_local,   -- B5
        src.meddra_version_override,
        src.uuid,
        src.treatment_possible_flag,
        src.treatment_description_text,
        src.treatment_description_text_local,   -- B5
        src.seriousnessmild,
        src.seriousnessuncomfortable,
        src.seriousnessaffectlifestyle,
        src.alert_term,
        src.always_serious_term,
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
        src.dev_event_desc,   -- B5 ("Added 6.0 Combo")
        src.last_modified_date
    from
        halodb.vw_gom_e2br3_e src;

