create or replace force editionable view interface_datamart.vw_gmdnct_x_collection (
    collection_id,
    collection_revision,
    gmdn_ct_code,
    last_modified_date,
    source_rowid
) as
    select
        src.collection_id,
        src.collection_revision,
        src.gmdn_ct_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gmdnct_x_collection src;


-- sqlcl_snapshot {"hash":"d6ad6eb6e8faa5213ac1f1cd186f9c67a94213b6","type":"VIEW","name":"VW_GMDNCT_X_COLLECTION","schemaName":"INTERFACE_DATAMART","sxml":""}