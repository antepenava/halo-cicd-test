create or replace force editionable view interface_datamart.vw_mir_clinical_event_info_code_choice (
    mir_clinical_event_info_code_choice_id,
    mir_clinical_event_info_id,
    imdrf_code_choice_value,
    seq_significance,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_clinical_event_info_code_choice_id,
        src.mir_clinical_event_info_id,
        src.imdrf_code_choice_value,
        src.seq_significance,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_clinical_event_info_code_choice src;


-- sqlcl_snapshot {"hash":"c54243b8f0fed59bbab8c3b3fd96345054cf5d35","type":"VIEW","name":"VW_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE","schemaName":"INTERFACE_DATAMART","sxml":""}