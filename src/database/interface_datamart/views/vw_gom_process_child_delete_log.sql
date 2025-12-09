create or replace force editionable view interface_datamart.vw_gom_process_child_delete_log (
    pk,
    gom_process_child_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_child_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_process_child_delete_log src;


-- sqlcl_snapshot {"hash":"543703f35b942f23656443d58f6ee5e3983fc81a","type":"VIEW","name":"VW_GOM_PROCESS_CHILD_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}