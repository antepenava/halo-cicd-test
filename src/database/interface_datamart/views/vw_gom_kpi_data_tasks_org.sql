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


-- sqlcl_snapshot {"hash":"75c3fa0621b9e9ad3eacdd02ea62ff27c10fc384","type":"VIEW","name":"VW_GOM_KPI_DATA_TASKS_ORG","schemaName":"INTERFACE_DATAMART","sxml":""}