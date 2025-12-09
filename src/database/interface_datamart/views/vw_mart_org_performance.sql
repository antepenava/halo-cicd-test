create or replace force editionable view interface_datamart.vw_mart_org_performance (
    person_name,
    tasks_completed,
    tasks_completed_late,
    tasks_open,
    task_date,
    source_rowid
) as
    select
        src.person_name,
        src.tasks_completed,
        src.tasks_completed_late,
        src.tasks_open,
        src.task_date,
        src.rowid as source_rowid
    from
        halodb.vw_mart_org_performance src;


-- sqlcl_snapshot {"hash":"848c8dbaf6ee5d31f2fa98b89d341c51966f1539","type":"VIEW","name":"VW_MART_ORG_PERFORMANCE","schemaName":"INTERFACE_DATAMART","sxml":""}