create or replace force editionable view interface_datamart.vw_dimension_stage_error_log (
    error_entity_id,
    error_id,
    error_description,
    error_object,
    error_time,
    source_rowid
) as
    select
        src.error_entity_id,
        src.error_id,
        src.error_description,
        src.error_object,
        src.error_time,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_stage_error_log src;


-- sqlcl_snapshot {"hash":"0fa188e1e4bf435537dd1a80d44a5ec6fec64cd6","type":"VIEW","name":"VW_DIMENSION_STAGE_ERROR_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}