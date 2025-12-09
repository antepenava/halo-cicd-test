create or replace force editionable view interface_datamart.vw_gom_process_master_linked_records_delete_log (
    pk,
    gom_process_master_linked_records_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_master_linked_records_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_process_master_linked_records_delete_log src;


-- sqlcl_snapshot {"hash":"9143eaccf1bf4e15eb9611b15c187b71509d5bd4","type":"VIEW","name":"VW_GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}