create or replace force editionable view halodb.vw_mir_patient_info_delete_log (
    pk,
    mir_patient_info_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_patient_info_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_patient_info_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"43ea009caa2537d2951be1329ebf7e4cc0db4785","type":"VIEW","name":"VW_MIR_PATIENT_INFO_DELETE_LOG","schemaName":"HALODB","sxml":""}