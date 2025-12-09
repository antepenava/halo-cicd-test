create or replace force editionable view interface_datamart.vw_mir_clinical_event_info_code_choice_delete_log (
    pk,
    mir_clinical_event_info_code_choice_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_clinical_event_info_code_choice_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_clinical_event_info_code_choice_delete_log src;


-- sqlcl_snapshot {"hash":"83bcfb1f29ca08a524f4cba835a88b13525cc1a9","type":"VIEW","name":"VW_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}