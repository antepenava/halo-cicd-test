-- liquibase formatted sql
-- changeset HALODB:1764329891452 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_si_period.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_si_period.sql:null:09458a3d11769c04cd4ffe8f0be436ba34bd3e02:create

create or replace force editionable view halodb.vw_gom_dev_si_period (
    gom_dev_si_period_id,
    gom_dev_similar_incidents_id,
    master_id,
    revision,
    seq_num,
    period_type_id,
    start_date,
    end_date,
    country_sim_dev,
    country_sim_inc,
    eea_ch_tr_sim_dev,
    eea_ch_tr_sim_inc,
    world_sim_dev,
    world_sim_inc,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        src.gom_dev_si_period_id,
        src.gom_dev_similar_incidents_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.period_type_id,
        src.start_date,
        src.end_date,
        src.country_sim_dev,
        src.country_sim_inc,
        src.eea_ch_tr_sim_dev,
        src.eea_ch_tr_sim_inc,
        src.world_sim_dev,
        src.world_sim_inc,
        src.created_date,
        src.last_modified_date,
        src.entity_id
    from
        gom_dev_si_period src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

