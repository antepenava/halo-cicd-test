create or replace force editionable view interface_datamart.vw_mir_mfr_investigation_delete_log (
    pk,
    mir_mfr_investigation_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_investigation_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_mfr_investigation_delete_log src;


-- sqlcl_snapshot {"hash":"3e30d20123cc4646acfd7239d37f7a826ad375cc","type":"VIEW","name":"VW_MIR_MFR_INVESTIGATION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}