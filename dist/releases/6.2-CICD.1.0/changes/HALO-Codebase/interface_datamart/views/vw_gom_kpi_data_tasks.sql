-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329962268 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_kpi_data_tasks.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_kpi_data_tasks.sql:null:03d08a41f2c294bff9f84f9c89b94ef336a92a83:create

create or replace force editionable view interface_datamart.vw_gom_kpi_data_tasks (
    process_id,
    task_id,
    territory_id,
    wf_id,
    allinstances,
    css,
    kpi_high,
    kpi_low,
    notok,
    ok_pct,
    process,
    task,
    territory,
    source_rowid
) as
    select
        src.process_id,
        src.task_id,
        src.territory_id,
        src.wf_id,
        src.allinstances,
        src.css,
        src.kpi_high,
        src.kpi_low,
        src.notok,
        src.ok_pct,
        src.process,
        src.task,
        src.territory,
        src.rowid as source_rowid
    from
        halodb.vw_gom_kpi_data_tasks src;

