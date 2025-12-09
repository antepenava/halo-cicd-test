create or replace force editionable view interface_datamart.vw_gmdn_collection_x_collection (
    gmdn_collection_x_collection_id,
    collection_id,
    collection_revision,
    gmdn_collection,
    last_modified_date,
    source_rowid
) as
    select
        src.gmdn_collection_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.gmdn_collection,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdn_collection_x_collection src;


-- sqlcl_snapshot {"hash":"0fef46ae826d5b2c9231d02508e8d02a2fa4e24f","type":"VIEW","name":"VW_GMDN_COLLECTION_X_COLLECTION","schemaName":"INTERFACE_DATAMART","sxml":""}