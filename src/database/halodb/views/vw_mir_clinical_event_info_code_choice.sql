create or replace force editionable view halodb.vw_mir_clinical_event_info_code_choice (
    mir_clinical_event_info_code_choice_id,
    mir_clinical_event_info_id,
    imdrf_code_choice_value,
    seq_significance,
    last_modified_date
) as
    select
        src.mir_clinical_event_info_code_choice_id,
        src.mir_clinical_event_info_id,
        src.imdrf_code_choice_value,
        src.seq_significance,
        src.last_modified_date
    from
        halodb.mir_clinical_event_info_code_choice src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"e998465968509db39300423662cacbd076a299b0","type":"VIEW","name":"VW_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE","schemaName":"HALODB","sxml":""}