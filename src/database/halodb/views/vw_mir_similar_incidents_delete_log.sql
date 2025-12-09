create or replace force editionable view halodb.vw_mir_similar_incidents_delete_log (
    pk,
    mir_similar_incidents_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_similar_incidents_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_similar_incidents_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a246ff7411a72ce98936623ae298dcda1edad1f9","type":"VIEW","name":"VW_MIR_SIMILAR_INCIDENTS_DELETE_LOG","schemaName":"HALODB","sxml":""}