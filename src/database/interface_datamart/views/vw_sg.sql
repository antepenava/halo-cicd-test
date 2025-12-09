create or replace force editionable view interface_datamart.vw_sg (
    id,
    status,
    source_rowid
) as
    select
        src.id,
        src.status,
        src.rowid as source_rowid
    from
        halodb.vw_sg src;


-- sqlcl_snapshot {"hash":"aabc73938efd7d18b71bc6a4a33387fad9142621","type":"VIEW","name":"VW_SG","schemaName":"INTERFACE_DATAMART","sxml":""}