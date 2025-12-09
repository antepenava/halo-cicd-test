create or replace force editionable view halodb.vw_gom_kpi_data_tasks (
    process,
    process_id,
    task,
    task_id,
    territory_id,
    kpi_low,
    kpi_high,
    territory,
    allinstances,
    ok_pct,
    css,
    notok,
    wf_id,
    entity_id
) as
    select
        process,
        process_id,
        task,
        task_id,
        territory_id,
        kpi_low,
        kpi_high,
        territory,
        allinstances,
        ok_pct,
        css,
        notok,
        wf_id,
        src.entity_id
    from
        halodb.gom_kpi_data_tasks src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"bb60e56902c6854ec88a638254b7a45e211d50b5","type":"VIEW","name":"VW_GOM_KPI_DATA_TASKS","schemaName":"HALODB","sxml":""}