create or replace force editionable view interface_datamart.vw_mir_patient_info_code_choice_delete_log (
    pk,
    mir_patient_info_code_choice_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_patient_info_code_choice_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_patient_info_code_choice_delete_log src;


-- sqlcl_snapshot {"hash":"3036c109776d307bb8b2602dc385ae78c8c51c85","type":"VIEW","name":"VW_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}