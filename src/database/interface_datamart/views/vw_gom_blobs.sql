create or replace force editionable view interface_datamart.vw_gom_blobs (
    gom_blobs_id,
    report_id,
    attachment,
    filename,
    base64,
    processed,
    processed_date,
    source_rowid
) as
    select
        src.id    as gom_blobs_id,
        src.report_id,
        src.attachment,
        src.filename,
        src.base64,
        src.processed,
        src.processed_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_blobs src;


-- sqlcl_snapshot {"hash":"27c431acf88c08d0d41396b3ffc28f870af82794","type":"VIEW","name":"VW_GOM_BLOBS","schemaName":"INTERFACE_DATAMART","sxml":""}