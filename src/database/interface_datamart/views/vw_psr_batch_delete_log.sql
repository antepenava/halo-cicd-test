create or replace force editionable view interface_datamart.vw_psr_batch_delete_log (
    pk,
    psr_batch_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.psr_batch_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_psr_batch_delete_log src;


-- sqlcl_snapshot {"hash":"74a3126b56ab24bc38feb7134a5b7c3ed576a4a8","type":"VIEW","name":"VW_PSR_BATCH_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}