create or replace force editionable view interface_datamart.vw_meddra_x_collection_delete_log (
    pk,
    meddra_x_collection_id,
    collection_id,
    collection_revision,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_x_collection_delete_log src;


-- sqlcl_snapshot {"hash":"481ecfea6edacbd19af9cf3c93a9b060dc5a352e","type":"VIEW","name":"VW_MEDDRA_X_COLLECTION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}