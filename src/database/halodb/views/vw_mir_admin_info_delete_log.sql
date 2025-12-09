create or replace force editionable view halodb.vw_mir_admin_info_delete_log (
    pk,
    mir_admin_info_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_admin_info_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_admin_info_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"72203900f669399d588c88839c94ab540c9443f8","type":"VIEW","name":"VW_MIR_ADMIN_INFO_DELETE_LOG","schemaName":"HALODB","sxml":""}