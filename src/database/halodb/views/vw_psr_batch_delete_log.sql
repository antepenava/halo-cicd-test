create or replace force editionable view halodb.vw_psr_batch_delete_log (
    pk,
    psr_batch_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.psr_batch_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.psr_batch_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9f75d97f65b8ec291d5b3b26469d2eb86370e474","type":"VIEW","name":"VW_PSR_BATCH_DELETE_LOG","schemaName":"HALODB","sxml":""}