-- liquibase formatted sql
-- changeset HALODB:1764329922207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mart_org_performance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mart_org_performance.sql:null:50a87e7c382dbe704629d0a40d0eb05b63318228:create

create or replace force editionable view halodb.vw_mart_org_performance (
    task_date,
    tasks_completed,
    tasks_open,
    tasks_completed_late,
    person_name
) as
    select
        task_date,
        tasks_completed,
        tasks_open,
        tasks_completed_late,
        person_name
    from
        halodb.mart_org_performance src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

