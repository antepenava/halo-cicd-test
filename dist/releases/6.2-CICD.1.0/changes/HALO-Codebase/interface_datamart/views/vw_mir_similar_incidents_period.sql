-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986782 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_similar_incidents_period.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_similar_incidents_period.sql:null:8c5674cb2e6cf6c86a6f6c1b922c22444c58cdf5:create

create or replace force editionable view interface_datamart.vw_mir_similar_incidents_period (
    mir_similar_incidents_period_id,
    mir_similar_incidents_period_type_id,
    master_id,
    revision,
    start_date,
    end_date,
    country_sim_inc,
    eea_ch_tr_sim_inc,
    world_sim_inc,
    country_sim_dev,
    eea_ch_tr_sim_dev,
    world_sim_dev,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_similar_incidents_period_id,
        src.mir_similar_incidents_period_type_id,
        src.master_id,
        src.revision,
        src.start_date,
        src.end_date,
        src.country_sim_inc,
        src.eea_ch_tr_sim_inc,
        src.world_sim_inc,
        src.country_sim_dev,
        src.eea_ch_tr_sim_dev,
        src.world_sim_dev,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_similar_incidents_period src;

