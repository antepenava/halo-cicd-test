create or replace force editionable view interface_datamart.vw_mir_mfr_inv_code_choice (
    mir_mfr_inv_code_choice_id,
    mir_mfr_investigation_id,
    mir_mfr_inv_code_choice_type_id,
    mir_mfr_inv_code_choice_value,
    seq_significance,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_mfr_inv_code_choice_id,
        src.mir_mfr_investigation_id,
        src.mir_mfr_inv_code_choice_type_id,
        src.mir_mfr_inv_code_choice_value,
        src.seq_significance,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_mfr_inv_code_choice src;


-- sqlcl_snapshot {"hash":"fe646d53567b3562fb6d6ddd003bbdcfe8e83240","type":"VIEW","name":"VW_MIR_MFR_INV_CODE_CHOICE","schemaName":"INTERFACE_DATAMART","sxml":""}