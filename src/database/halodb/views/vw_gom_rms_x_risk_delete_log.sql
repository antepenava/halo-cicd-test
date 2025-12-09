create or replace force editionable view halodb.vw_gom_rms_x_risk_delete_log (
    pk,
    gom_rms_x_risk_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rms_x_risk_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_rms_x_risk_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b236d5b3829addca851bd481259fd7df80e74c97","type":"VIEW","name":"VW_GOM_RMS_X_RISK_DELETE_LOG","schemaName":"HALODB","sxml":""}