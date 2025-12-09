create or replace force editionable view interface_datamart.vw_gmdn_x_collection (
    gmdn_x_collection_id,
    collection_id,
    collection_revision,
    gmdn_code,
    last_modified_date,
    source_rowid
) as
    select
        src.gmdn_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.gmdn_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdn_x_collection src;


-- sqlcl_snapshot {"hash":"33bab21d782ef08705cbc110c07aefe1374ed0ac","type":"VIEW","name":"VW_GMDN_X_COLLECTION","schemaName":"INTERFACE_DATAMART","sxml":""}