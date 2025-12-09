-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329962347 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_kpi_data_tasks_org.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_kpi_data_tasks_org.sql:null:75c3fa0621b9e9ad3eacdd02ea62ff27c10fc384:create

create or replace force editionable view interface_datamart.vw_gom_kpi_data_tasks_org (
    orgentity_id,
    process_id,
    task_id,
    wf_id,
    allinstances,
    css,
    kpi_high,
    kpi_low,
    notok,
    ok_pct,
    orgentity,
    process,
    task,
    source_rowid
) as
    select
        src.orgentity_id,
        src.process_id,
        src.task_id,
        src.wf_id,
        src.allinstances,
        src.css,
        src.kpi_high,
        src.kpi_low,
        src.notok,
        src.ok_pct,
        src.orgentity,
        src.process,
        src.task,
        src.rowid as source_rowid
    from
        halodb.vw_gom_kpi_data_tasks_org src;

