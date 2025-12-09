create or replace force editionable view interface_datamart.vw_record_series (
    category_id,
    series_id,
    status_id,
    master_id,
    comments,
    create_time,
    deleted,
    delete_time,
    source_rowid
) as
    select
        src.category_id,
        src.series_id,
        src.status_id,
        src.master_id,
        src.comments,
        src.create_time,
        src.deleted,
        src.delete_time,
        src.rowid as source_rowid
    from
        halodb.vw_record_series src;


-- sqlcl_snapshot {"hash":"3f2780e72ce4b630314e51659ad8089fcad4da9c","type":"VIEW","name":"VW_RECORD_SERIES","schemaName":"INTERFACE_DATAMART","sxml":""}