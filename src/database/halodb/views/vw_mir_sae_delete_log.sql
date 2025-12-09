create or replace force editionable view halodb.vw_mir_sae_delete_log (
    pk,
    mir_sae_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_sae_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_sae_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"c1bd8151d8a219511471e6b5ae4de498b817e6b3","type":"VIEW","name":"VW_MIR_SAE_DELETE_LOG","schemaName":"HALODB","sxml":""}