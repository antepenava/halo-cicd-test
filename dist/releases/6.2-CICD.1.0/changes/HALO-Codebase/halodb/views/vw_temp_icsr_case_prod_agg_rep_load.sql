-- liquibase formatted sql
-- changeset HALODB:1764329940706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_case_prod_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_case_prod_agg_rep_load.sql:null:897ffb917825f450c1f672ee7f72c8df3f9b6114:create

create or replace force editionable view halodb.vw_temp_icsr_case_prod_agg_rep_load (
    master_id,
    revision,
    incident_drug_dose_cumulative_d,
    incident_drug_reported_name_other_suspect_d,
    incident_drug_coded_title_other_suspect_d,
    incident_drug_coded_title_conmeds_d,
    incident_drug_coded_title_interacting_d,
    incident_drug_coded_title_notadmin_d,
    entity_id
) as
    select
        master_id,
        revision,
        incident_drug_dose_cumulative_d,
        incident_drug_reported_name_other_suspect_d,
        incident_drug_coded_title_other_suspect_d,
        incident_drug_coded_title_conmeds_d,
        incident_drug_coded_title_interacting_d,
        incident_drug_coded_title_notadmin_d,
        entity_id
    from
        halodb.temp_icsr_case_prod_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

