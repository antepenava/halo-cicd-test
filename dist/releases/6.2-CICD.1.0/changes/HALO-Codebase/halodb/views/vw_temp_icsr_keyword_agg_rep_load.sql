-- liquibase formatted sql
-- changeset HALODB:1764329940775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_keyword_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_keyword_agg_rep_load.sql:null:156d7d5e59459df20fb592eb9ff1ee0235b13e1b:create

create or replace force editionable view halodb.vw_temp_icsr_keyword_agg_rep_load (
    master_id,
    keyword,
    keyword_classification,
    incident_patient_is_pregnant_flag,
    susar_flag,
    entity_id
) as
    select
        master_id,
        keyword,
        keyword_classification,
        incident_patient_is_pregnant_flag,
        susar_flag,
        entity_id
    from
        halodb.temp_icsr_keyword_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

