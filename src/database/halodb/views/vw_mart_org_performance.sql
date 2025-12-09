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


-- sqlcl_snapshot {"hash":"50a87e7c382dbe704629d0a40d0eb05b63318228","type":"VIEW","name":"VW_MART_ORG_PERFORMANCE","schemaName":"HALODB","sxml":""}