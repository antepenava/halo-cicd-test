create or replace force editionable view halodb.vw_meddra_synonym_delete_log (
    pk,
    meddra_synonym_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_synonym_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_synonym_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"620e215b2e3ca087462909f29eb735c1517f0d59","type":"VIEW","name":"VW_MEDDRA_SYNONYM_DELETE_LOG","schemaName":"HALODB","sxml":""}