create or replace force editionable view interface_datamart.vw_mir_device_class_ivdr_delete_log (
    pk,
    mir_device_class_ivdr_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_class_ivdr_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_class_ivdr_delete_log src;


-- sqlcl_snapshot {"hash":"4d6c8f338bde9cc4a6ef36a3362f86d917773aec","type":"VIEW","name":"VW_MIR_DEVICE_CLASS_IVDR_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}