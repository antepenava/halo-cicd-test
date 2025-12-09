create or replace force editionable view halodb.vw_mir_psr_participating_country_delete_log (
    pk,
    mir_psr_participating_country_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_participating_country_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_psr_participating_country_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"184f23f6895848baf42486145e1edc61d047991d","type":"VIEW","name":"VW_MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG","schemaName":"HALODB","sxml":""}