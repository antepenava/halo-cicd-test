create or replace force editionable view interface_datamart.vw_gom_rms_x_risk_delete_log (
    pk,
    gom_rms_x_risk_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rms_x_risk_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rms_x_risk_delete_log src;


-- sqlcl_snapshot {"hash":"27df21feccb5e808d2ba632b0f042cb06c99f708","type":"VIEW","name":"VW_GOM_RMS_X_RISK_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}