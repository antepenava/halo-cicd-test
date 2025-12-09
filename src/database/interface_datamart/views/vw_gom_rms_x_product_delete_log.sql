create or replace force editionable view interface_datamart.vw_gom_rms_x_product_delete_log (
    pk,
    gom_rms_x_product_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rms_x_product_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rms_x_product_delete_log src;


-- sqlcl_snapshot {"hash":"4db56eb7dd5c5dba4395f2c8e613520d17d876ef","type":"VIEW","name":"VW_GOM_RMS_X_PRODUCT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}