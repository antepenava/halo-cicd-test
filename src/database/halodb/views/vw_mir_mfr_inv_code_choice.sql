create or replace force editionable view halodb.vw_mir_mfr_inv_code_choice (
    mir_mfr_inv_code_choice_id,
    mir_mfr_investigation_id,
    mir_mfr_inv_code_choice_value,
    mir_mfr_inv_code_choice_type_id,
    seq_significance,
    last_modified_date
) as
    select
        src.mir_mfr_inv_code_choice_id,
        src.mir_mfr_investigation_id,
        src.mir_mfr_inv_code_choice_value,
        src.mir_mfr_inv_code_choice_type_id,
        src.seq_significance,
        src.last_modified_date
    from
        halodb.mir_mfr_inv_code_choice src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9e466fdbcf64c8760d96bef3bf0cfbc88d9af8db","type":"VIEW","name":"VW_MIR_MFR_INV_CODE_CHOICE","schemaName":"HALODB","sxml":""}