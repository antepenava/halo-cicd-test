create or replace force editionable view interface_datamart.vw_dimension_execution_log (
    activity_entity_id,
    activity_id,
    activity_description,
    activity_time,
    source_rowid
) as
    select
        src.activity_entity_id,
        src.activity_id,
        src.activity_description,
        src.activity_time,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_execution_log src;


-- sqlcl_snapshot {"hash":"49a0691302d38a33f7e956c27b622ee4dc2eb7a9","type":"VIEW","name":"VW_DIMENSION_EXECUTION_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}