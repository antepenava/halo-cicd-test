create or replace force editionable view interface_datamart.vw_mir_clinical_event_info_delete_log (
    pk,
    mir_clinical_event_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_clinical_event_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_clinical_event_info_delete_log src;


-- sqlcl_snapshot {"hash":"560c817da1afea8dc693277243d8291e97d0bb9e","type":"VIEW","name":"VW_MIR_CLINICAL_EVENT_INFO_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}