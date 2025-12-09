-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986937 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_trend.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_trend.sql:null:fec1520962fe29b1b96d2dd8144f2e532c2338de:create

create or replace force editionable view interface_datamart.vw_mir_trend (
    mir_trend_id,
    master_id,
    revision,
    identified_date,
    desc_narrative,
    analysis_time_period,
    est_trigger_level,
    subm_individually_flag,
    subm_to_ncas_details,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_trend_id,
        src.master_id,
        src.revision,
        src.identified_date,
        src.desc_narrative,
        src.analysis_time_period,
        src.est_trigger_level,
        src.subm_individually_flag,
        src.subm_to_ncas_details,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_trend src;

