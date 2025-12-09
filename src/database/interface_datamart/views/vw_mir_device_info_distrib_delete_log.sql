create or replace force editionable view interface_datamart.vw_mir_device_info_distrib_delete_log (
    pk,
    mir_device_info_distrib_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_distrib_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_info_distrib_delete_log src;


-- sqlcl_snapshot {"hash":"7e825e2ce24cbf09aaf652069cd4e0c49f84bbc1","type":"VIEW","name":"VW_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}