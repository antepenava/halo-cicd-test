-- liquibase formatted sql
-- changeset HALODB:1764329899820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_kpi_data_tasks_org.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_kpi_data_tasks_org.sql:null:0f1318f69ce588b2c9569fe614c768a6dc0dc1fa:create

create or replace force editionable view halodb.vw_gom_kpi_data_tasks_org (
    process,
    process_id,
    task,
    task_id,
    orgentity_id,
    kpi_low,
    kpi_high,
    orgentity,
    allinstances,
    ok_pct,
    css,
    notok,
    wf_id,
    entity_id
) as
    select
        src.process,
        src.process_id,
        src.task,
        src.task_id,
        src.orgentity_id,
        src.kpi_low,
        src.kpi_high,
        src.orgentity,
        src.allinstances,
        src.ok_pct,
        src.css,
        src.notok,
        src.wf_id,
        src.entity_id
    from
        halodb.gom_kpi_data_tasks_org src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

