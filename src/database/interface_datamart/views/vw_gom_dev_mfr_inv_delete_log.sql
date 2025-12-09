create or replace force editionable view interface_datamart.vw_gom_dev_mfr_inv_delete_log (
    pk,
    gom_dev_mfr_inv_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_mfr_inv_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_dev_mfr_inv_delete_log src;


-- sqlcl_snapshot {"hash":"7a446707476c54067aa7056d933f9c289bc5bd04","type":"VIEW","name":"VW_GOM_DEV_MFR_INV_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}