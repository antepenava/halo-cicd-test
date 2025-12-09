create or replace force editionable view interface_datamart.vw_mir_mfr_inv_code_choice_delete_log (
    pk,
    mir_mfr_inv_code_choice_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_inv_code_choice_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_mfr_inv_code_choice_delete_log src;


-- sqlcl_snapshot {"hash":"633dea7aaee435b4c1587eb19481fc115118d6be","type":"VIEW","name":"VW_MIR_MFR_INV_CODE_CHOICE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}