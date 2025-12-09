create or replace force editionable view interface_datamart.vw_mir_device_info_delete_log (
    pk,
    mir_device_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_info_delete_log src;


-- sqlcl_snapshot {"hash":"c5adc1d58e2ad25d93f73da9209ef880b2cfd899","type":"VIEW","name":"VW_MIR_DEVICE_INFO_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}