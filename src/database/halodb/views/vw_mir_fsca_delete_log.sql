create or replace force editionable view halodb.vw_mir_fsca_delete_log (
    pk,
    mir_fsca_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_fsca_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_fsca_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"783a2e4ee8ec9470af42385170389717aed24402","type":"VIEW","name":"VW_MIR_FSCA_DELETE_LOG","schemaName":"HALODB","sxml":""}