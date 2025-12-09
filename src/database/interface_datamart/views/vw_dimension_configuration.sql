create or replace force editionable view interface_datamart.vw_dimension_configuration (
    parameter,
    value,
    source_rowid
) as
    select
        src.parameter,
        src.value,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_configuration src;


-- sqlcl_snapshot {"hash":"493e87100e2f4b8c36b6cd6107c60d4028e1194e","type":"VIEW","name":"VW_DIMENSION_CONFIGURATION","schemaName":"INTERFACE_DATAMART","sxml":""}