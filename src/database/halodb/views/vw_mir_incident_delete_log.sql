create or replace force editionable view halodb.vw_mir_incident_delete_log (
    pk,
    mir_incident_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_incident_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_incident_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b3ba8af53ae71b5391ab69b746870adf2df3a20e","type":"VIEW","name":"VW_MIR_INCIDENT_DELETE_LOG","schemaName":"HALODB","sxml":""}