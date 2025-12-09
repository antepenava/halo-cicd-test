create or replace force editionable view halodb.vw_meddra_history_delete_log (
    pk,
    meddra_history_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_history_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_history_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"913322c0bb7aefe15f5bc1b9c3e732508ed97c29","type":"VIEW","name":"VW_MEDDRA_HISTORY_DELETE_LOG","schemaName":"HALODB","sxml":""}