-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959846 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_dev_si_period.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_dev_si_period.sql:null:8f8f4da529a1f3c7bdc71b454d957ede311c97b2:create

create or replace force editionable view interface_datamart.vw_gom_dev_si_period (
    gom_dev_si_period_id,
    gom_dev_similar_incidents_id,
    period_type_id,
    master_id,
    revision,
    seq_num,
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
    source_rowid
) as
    select
        src.gom_dev_si_period_id,
        src.gom_dev_similar_incidents_id,
        src.period_type_id,
        src.master_id,
        src.revision,
        src.seq_num,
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
        src.rowid as source_rowid
    from
        halodb.vw_gom_dev_si_period src;

