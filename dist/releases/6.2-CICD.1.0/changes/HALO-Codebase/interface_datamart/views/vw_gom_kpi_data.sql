-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329962109 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_kpi_data.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_kpi_data.sql:null:3d340b3b74b1c9fe8cb9663f17fea7a0d7f4eadf:create

create or replace force editionable view interface_datamart.vw_gom_kpi_data (
    process_id,
    territory_id,
    wf_id,
    allinstances,
    css,
    kpi_high,
    kpi_low,
    notok,
    ok_pct,
    process,
    territory,
    source_rowid
) as
    select
        src.process_id,
        src.territory_id,
        src.wf_id,
        src.allinstances,
        src.css,
        src.kpi_high,
        src.kpi_low,
        src.notok,
        src.ok_pct,
        src.process,
        src.territory,
        src.rowid as source_rowid
    from
        halodb.vw_gom_kpi_data src;

