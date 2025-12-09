create or replace force editionable view halodb.vw_mart_dataquery_case_series (
    run_master_id,
    run_revision,
    case_master_id,
    case_revision,
    comments,
    category,
    source_system_ref
) as
    select
        src.run_master_id,
        src.run_revision,
        src.case_master_id,
        src.case_revision,
        src.comments,
        src.category,
        src.source_system_ref
    from
        halodb.mart_dataquery_case_series src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"8c8ea7fe66bb25c96abf063ab18ae765353a1a15","type":"VIEW","name":"VW_MART_DATAQUERY_CASE_SERIES","schemaName":"HALODB","sxml":""}