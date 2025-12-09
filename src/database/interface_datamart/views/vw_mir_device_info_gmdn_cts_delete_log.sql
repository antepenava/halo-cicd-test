create or replace force editionable view interface_datamart.vw_mir_device_info_gmdn_cts_delete_log (
    pk,
    mir_device_info_gmdn_cts_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_gmdn_cts_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_info_gmdn_cts_delete_log src;


-- sqlcl_snapshot {"hash":"74eb1874f7d19eee4cf3e49d6ed1bfd22463a858","type":"VIEW","name":"VW_MIR_DEVICE_INFO_GMDN_CTS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}