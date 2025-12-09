create or replace force editionable view interface_datamart.vw_dimension_refresh (
    master_id,
    revision,
    master_coreprocess,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.master_coreprocess,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_refresh src;


-- sqlcl_snapshot {"hash":"eab95f6e4c5064bcf5440e561de0d09f391ec2aa","type":"VIEW","name":"VW_DIMENSION_REFRESH","schemaName":"INTERFACE_DATAMART","sxml":""}