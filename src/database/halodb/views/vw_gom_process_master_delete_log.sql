create or replace force editionable view halodb.vw_gom_process_master_delete_log (
    pk,
    gom_process_master_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_master_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_process_master_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"0764bda3c63014a7011f9c287392aab340d9e212","type":"VIEW","name":"VW_GOM_PROCESS_MASTER_DELETE_LOG","schemaName":"HALODB","sxml":""}