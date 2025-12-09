-- liquibase formatted sql
-- changeset HALODB:1764329941120 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_prod_g_k_r_agg_rep_load_test1.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_prod_g_k_r_agg_rep_load_test1.sql:null:273a4dc061a93fc63d9b50bd54ccedc8bd08232b:create

create or replace force editionable view halodb.vw_temp_icsr_prod_g_k_r_agg_rep_load_test1 (
    master_id,
    revision,
    product_id,
    aggr_g_k_4_r_9_1,
    aggr_dist_g_k_4_r_9_1,
    aggr_g_k_4_r_9_2b,
    aggr_dist_g_k_4_r_9_2b,
    aggr_g_k_4_r_10_1,
    aggr_dist_g_k_4_r_10_1,
    aggr_incident_drug_dose_d,
    aggr_incident_drug_dose_distinct_d,
    aggr_incident_drug_dose_interval_d,
    aggr_incident_drug_dose_interval_distinct_d,
    aggr_incident_drug_batch_num,
    aggr_incident_drug_batch_num_distinct,
    aggr_incident_drug_dosage_admin_start_end_date_d,
    aggr_incident_drug_dosage_admin_start_end_date_distinct_d,
    aggr_incident_drug_administration_frequency,
    aggr_incident_drug_administration_frequency_distinct,
    aggr_incident_drug_administration_duration_d,
    aggr_incident_drug_administration_duration_distinct_d,
    aggr_incident_drug_dose_description,
    aggr_incident_drug_dose_description_distinct,
    drug_dosage_roa_code_id,
    drug_dosage_roa_code_id_distinct,
    incident_drug_indication,
    incident_drug_substance_strength_value_d,
    incident_drug_substance_name,
    incident_drug_indication_meddra_code,
    incident_drug_additional_info_code,
    incident_drug_substance_group_name,
    product_group_name,
    entity_id
) as
    select
        master_id,
        revision,
        product_id,
        aggr_g_k_4_r_9_1,
        aggr_dist_g_k_4_r_9_1,
        aggr_g_k_4_r_9_2b,
        aggr_dist_g_k_4_r_9_2b,
        aggr_g_k_4_r_10_1,
        aggr_dist_g_k_4_r_10_1,
        aggr_incident_drug_dose_d,
        aggr_incident_drug_dose_distinct_d,
        aggr_incident_drug_dose_interval_d,
        aggr_incident_drug_dose_interval_distinct_d,
        aggr_incident_drug_batch_num,
        aggr_incident_drug_batch_num_distinct,
        aggr_incident_drug_dosage_admin_start_end_date_d,
        aggr_incident_drug_dosage_admin_start_end_date_distinct_d,
        aggr_incident_drug_administration_frequency,
        aggr_incident_drug_administration_frequency_distinct,
        aggr_incident_drug_administration_duration_d,
        aggr_incident_drug_administration_duration_distinct_d,
        aggr_incident_drug_dose_description,
        aggr_incident_drug_dose_description_distinct,
        drug_dosage_roa_code_id,
        drug_dosage_roa_code_id_distinct,
        incident_drug_indication,
        incident_drug_substance_strength_value_d,
        incident_drug_substance_name,
        incident_drug_indication_meddra_code,
        incident_drug_additional_info_code,
        incident_drug_substance_group_name,
        product_group_name,
        entity_id
    from
        halodb.temp_icsr_prod_g_k_r_agg_rep_load_test1 src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

