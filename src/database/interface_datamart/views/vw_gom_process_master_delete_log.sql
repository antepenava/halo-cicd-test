create or replace force editionable view interface_datamart.vw_gom_process_master_delete_log (
    pk,
    gom_process_master_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_master_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_process_master_delete_log src;


-- sqlcl_snapshot {"hash":"250c4baed38f41a81b5ef297e3904908e53a2a9f","type":"VIEW","name":"VW_GOM_PROCESS_MASTER_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}