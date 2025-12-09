create or replace force editionable view interface_datamart.vw_gom_collection_x_prd_flat_delete_log (
    pk,
    gom_collection_x_prd_flat_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_collection_x_prd_flat_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_collection_x_prd_flat_delete_log src;


-- sqlcl_snapshot {"hash":"01cc1b3a6d62e2c456421337fa018f1e37898fdb","type":"VIEW","name":"VW_GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}