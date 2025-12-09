create or replace force editionable view interface_datamart.vw_gmdn_x_collection_delete_log (
    pk,
    gmdn_x_collection_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_x_collection_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_x_collection_delete_log src;


-- sqlcl_snapshot {"hash":"5d365241bb13ebc96eab2a851ca0fa65d5033659","type":"VIEW","name":"VW_GMDN_X_COLLECTION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}