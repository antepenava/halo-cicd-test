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


-- sqlcl_snapshot {"hash":"03d08a41f2c294bff9f84f9c89b94ef336a92a83","type":"VIEW","name":"VW_GOM_KPI_DATA_TASKS","schemaName":"INTERFACE_DATAMART","sxml":""}