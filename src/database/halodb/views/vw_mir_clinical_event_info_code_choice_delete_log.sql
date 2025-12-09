create or replace force editionable view halodb.vw_mir_clinical_event_info_code_choice_delete_log (
    pk,
    mir_clinical_event_info_code_choice_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_clinical_event_info_code_choice_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_clinical_event_info_code_choice_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"78e4e81933975098033acb169306bfeda75e0a96","type":"VIEW","name":"VW_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG","schemaName":"HALODB","sxml":""}