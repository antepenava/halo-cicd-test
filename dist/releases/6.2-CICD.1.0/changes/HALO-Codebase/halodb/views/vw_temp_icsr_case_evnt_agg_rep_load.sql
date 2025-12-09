-- liquibase formatted sql
-- changeset HALODB:1764329940627 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_case_evnt_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_case_evnt_agg_rep_load.sql:null:4d4a321b739592b06492783e5f426167403784b0:create

create or replace force editionable view halodb.vw_temp_icsr_case_evnt_agg_rep_load (
    master_id,
    revision,
    incident_event_meddra_soc_d,
    total_outcome,
    total_event,
    max_e_i_5,
    incident_event_start_date_d,
    incident_event_meddra_pt_d,
    incident_event_country_occurred,
    incident_event_intensity,
    incident_event_as_reported_d,
    fatal_lt_events_pt_d,
    event_seriousness_pt_d1,
    event_serious_pt_d1,
    event_nonserious_pt_d1,
    incident_event_meddra_llt_d,
    fatal_lt_events_llt_d,
    event_seriousness_d1,
    events_serious_d1,
    events_nonserious_d1,
    incident_event_outcome_d,
    incident_event_medical_confirmation_d,
    incident_seriousness,
    incident_seriousness_fatal_life_threatening_d,
    incident_seriousness_d1,
    entity_id
) as
    select
        master_id,
        revision,
        incident_event_meddra_soc_d,
        total_outcome,
        total_event,
        max_e_i_5,
        incident_event_start_date_d,
        incident_event_meddra_pt_d,
        incident_event_country_occurred,
        incident_event_intensity,
        incident_event_as_reported_d,
        fatal_lt_events_pt_d,
        event_seriousness_pt_d1,
        event_serious_pt_d1,
        event_nonserious_pt_d1,
        incident_event_meddra_llt_d,
        fatal_lt_events_llt_d,
        event_seriousness_d1,
        events_serious_d1,
        events_nonserious_d1,
        incident_event_outcome_d,
        incident_event_medical_confirmation_d,
        incident_seriousness,
        incident_seriousness_fatal_life_threatening_d,
        incident_seriousness_d1,
        entity_id
    from
        halodb.temp_icsr_case_evnt_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

