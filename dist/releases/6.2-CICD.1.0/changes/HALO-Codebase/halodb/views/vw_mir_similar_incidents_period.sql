-- liquibase formatted sql
-- changeset HALODB:1764329931605 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_similar_incidents_period.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_similar_incidents_period.sql:null:57340214606211f0ed417860b38bc138cf89c8bd:create

create or replace force editionable view halodb.vw_mir_similar_incidents_period (
    mir_similar_incidents_period_id,
    start_date,
    end_date,
    country_sim_inc,
    eea_ch_tr_sim_inc,
    world_sim_inc,
    country_sim_dev,
    eea_ch_tr_sim_dev,
    world_sim_dev,
    mir_similar_incidents_period_type_id,
    master_id,
    revision,
    created_date,
    last_modified_date
) as
    select
        src.mir_similar_incidents_period_id,
        src.start_date,
        src.end_date,
        src.country_sim_inc,
        src.eea_ch_tr_sim_inc,
        src.world_sim_inc,
        src.country_sim_dev,
        src.eea_ch_tr_sim_dev,
        src.world_sim_dev,
        src.mir_similar_incidents_period_type_id,
        src.master_id,
        src.revision,
        src.created_date,
        src.last_modified_date
    from
        halodb.mir_similar_incidents_period src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

