-- liquibase formatted sql
-- changeset HALODB:1764329940847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_prod_evnt_g_k_9_i_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_prod_evnt_g_k_9_i_agg_rep_load.sql:null:20a78d7d0acfcec6e961af8551dd02cb0648712a:create

create or replace force editionable view halodb.vw_temp_icsr_prod_evnt_g_k_9_i_agg_rep_load (
    master_id,
    revision,
    event_id,
    product_id,
    incident_drug_event_dechallenge,
    incident_drug_event_rechallenge,
    incident_drug_event_start_time_interval_d,
    incident_drug_event_end_time_interval_d,
    incident_drug_event_assessment_result_determined_d,
    incident_drug_event_assessment_result_reported_d,
    incident_drug_event_assessment_result_worsecase_d,
    incident_drug_event_listedness_primary,
    incident_drug_event_recur,
    entity_id
) as
    select
        master_id,
        revision,
        event_id,
        product_id,
        incident_drug_event_dechallenge,
        incident_drug_event_rechallenge,
        incident_drug_event_start_time_interval_d,
        incident_drug_event_end_time_interval_d,
        incident_drug_event_assessment_result_determined_d,
        incident_drug_event_assessment_result_reported_d,
        incident_drug_event_assessment_result_worsecase_d,
        incident_drug_event_listedness_primary,
        incident_drug_event_recur,
        entity_id
    from
        halodb.temp_icsr_prod_evnt_g_k_9_i_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

