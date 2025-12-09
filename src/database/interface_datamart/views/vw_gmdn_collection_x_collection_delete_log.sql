create or replace force editionable view interface_datamart.vw_gmdn_collection_x_collection_delete_log (
    pk,
    gmdn_collection_x_collection_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_collection_x_collection_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_collection_x_collection_delete_log src;


-- sqlcl_snapshot {"hash":"9fe8a6e21149831baa0a713aab1292f500c06f56","type":"VIEW","name":"VW_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}