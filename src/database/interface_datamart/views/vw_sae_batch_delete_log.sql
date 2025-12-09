create or replace force editionable view interface_datamart.vw_sae_batch_delete_log (
    pk,
    sae_batch_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.sae_batch_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_sae_batch_delete_log src;


-- sqlcl_snapshot {"hash":"e36a13258b19e83f661082f9cf29a29032631852","type":"VIEW","name":"VW_SAE_BATCH_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}