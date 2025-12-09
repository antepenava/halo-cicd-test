create or replace force editionable view interface_datamart.vw_mart_dataquery_case_series (
    case_master_id,
    run_master_id,
    case_revision,
    category,
    comments,
    run_revision,
    source_system_ref,
    source_rowid
) as
    select
        src.case_master_id,
        src.run_master_id,
        src.case_revision,
        src.category,
        src.comments,
        src.run_revision,
        src.source_system_ref,
        src.rowid as source_rowid
    from
        halodb.vw_mart_dataquery_case_series src;


-- sqlcl_snapshot {"hash":"1a1bc4b999278bf761d349a4b1f0f496bab0b32e","type":"VIEW","name":"VW_MART_DATAQUERY_CASE_SERIES","schemaName":"INTERFACE_DATAMART","sxml":""}